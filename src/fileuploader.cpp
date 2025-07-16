#include "fileuploader.h"
#include "listsquery.h"

#include <QFile>
#include <QFileInfo>
#include <QMimeDatabase>
#include <QNetworkRequest>
#include <QNetworkReply>
#include <QHttpPart>
#include <QHttpMultiPart>
#include <QJsonObject>
#include <QJsonDocument>
#include <QSettings>
#include <QDebug>

static QString baseUrl() {
    return QStringLiteral("https://practiceserverrepo.onrender.com");
}

FileUploader::FileUploader(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager), listsQuery(nullptr)
{}

QString FileUploader::subjectName() const {
    return m_subjectName;
}

void FileUploader::setSubjectName(const QString& subjectName) {
    if (m_subjectName != subjectName) {
        m_subjectName = subjectName;
        emit subjectNameChanged();
    }
}

void FileUploader::setListsQuery(ListsQuery* query) {
    listsQuery = query;
}

void FileUploader::uploadFiles(const QStringList& filePaths, const QString& folderName)
{
    QSettings settings;
    int ownerId = settings.value("user_id").toInt();

    if (ownerId == 0) {
        emit uploadFailed(QStringLiteral("Пользователь не авторизован"));
        return;
    }

    if (m_subjectName.isEmpty()) {
        emit uploadFailed(QStringLiteral("Название предмета не задано"));
        return;
    }

    getSubjectId(filePaths, folderName, ownerId);
}

void FileUploader::getSubjectId(const QStringList& filePaths, const QString& folderName, int ownerId)
{
    if (!listsQuery) {
        emit uploadFailed(QStringLiteral("ListsQuery не установлен"));
        return;
    }

    disconnect(listsQuery, &ListsQuery::subjectsListReceived, this, nullptr);

    connect(listsQuery, &ListsQuery::subjectsListReceived, this, [=](const QStringList& subjects) {
        if (!subjects.contains(m_subjectName)) {
            emit uploadFailed(QStringLiteral("Предмет не найден: %1").arg(m_subjectName));
            return;
        }

        QUrl subjectUrl(QString("%1/subject/%2").arg(baseUrl(), QString::fromUtf8(QUrl::toPercentEncoding(m_subjectName))));
        QNetworkRequest subjectRequest(subjectUrl);
        QNetworkReply* reply = manager->get(subjectRequest);

        connect(reply, &QNetworkReply::finished, this, [=]() {
            reply->deleteLater();

            if (reply->error() != QNetworkReply::NoError) {
                emit uploadFailed(QStringLiteral("Ошибка запроса предмета: %1").arg(reply->errorString()));
                return;
            }

            QJsonDocument doc = QJsonDocument::fromJson(reply->readAll());
            QJsonObject obj = doc.object();
            int subjectId = obj["id"].toInt();

            if (subjectId == 0) {
                emit uploadFailed(QStringLiteral("Некорректный ID предмета"));
                return;
            }

            createFolder(ownerId, folderName, subjectId, filePaths, true);
        });
    });

    listsQuery->fetchSubjectsList();
}

void FileUploader::createFolder(int ownerId, const QString& folderName, int subjectId, const QStringList& filePaths, bool startUploadAfterCreate)
{
    QUrl url(QString("%1/folders/create").arg(baseUrl()));
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader, QStringLiteral("application/json"));

    QJsonObject json;
    json["name"] = folderName;
    json["owner_id"] = ownerId;
    json["subject_id"] = subjectId;
    json["theme_id"] = QJsonValue::Null;

    QNetworkReply* reply = manager->post(request, QJsonDocument(json).toJson());

    connect(reply, &QNetworkReply::finished, this, [=]() {
        reply->deleteLater();

        if (reply->error() == QNetworkReply::NoError) {
            if (startUploadAfterCreate) {
                doUpload(filePaths, folderName, ownerId, true);
            }
        } else {
            emit uploadFailed(QStringLiteral("Ошибка создания папки: %1").arg(reply->errorString()));
        }
    });
}

void FileUploader::doUpload(const QStringList& filePaths, const QString& folderName, int ownerId, bool retrying)
{
    QUrl url(QString("%1/folders/%2/%3/upload").arg(baseUrl(), QString::number(ownerId), folderName));
    QNetworkRequest request(url);

    QHttpMultiPart* multiPart = new QHttpMultiPart(QHttpMultiPart::FormDataType);
    QMimeDatabase mimeDb;

    for (const QString& path : filePaths) {
        QFileInfo fileInfo(path);
        QFile* file = new QFile(path);
        if (!file->open(QIODevice::ReadOnly)) {
            qWarning() << "Не удалось открыть файл для чтения:" << path;
            delete file;
            continue;
        }

        QHttpPart filePart;
        filePart.setHeader(QNetworkRequest::ContentDispositionHeader,
                           QString("form-data; name=\"files\"; filename=\"%1\"").arg(fileInfo.fileName()));
        filePart.setHeader(QNetworkRequest::ContentTypeHeader, mimeDb.mimeTypeForFile(fileInfo).name());
        filePart.setBodyDevice(file);
        file->setParent(multiPart);
        multiPart->append(filePart);
    }

    QNetworkReply* reply = manager->post(request, multiPart);

    connect(reply, &QNetworkReply::finished, this, [=]() {
        reply->deleteLater();
        multiPart->deleteLater();

        if (reply->error() == QNetworkReply::NoError) {
            emit uploadSuccess();
        } else {
            if (reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt() == 404 && !retrying) {
                if (m_subjectId > 0) {
                    createFolder(ownerId, folderName, m_subjectId, filePaths, true);
                } else {
                    emit uploadFailed(QStringLiteral("Неизвестен subjectId для создания папки"));
                }
            } else {
                emit uploadFailed(QStringLiteral("Ошибка загрузки: %1").arg(reply->errorString()));
            }
        }
    });
}
