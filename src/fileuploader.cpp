#include "fileuploader.h"
#include <QFile>
#include <QFileInfo>
#include <QMimeDatabase>
#include <QNetworkRequest>
#include <QHttpPart>
#include <QJsonObject>
#include <QJsonDocument>
#include <QSettings>
#include <QDebug>

static QString baseUrl() {
    return "https://practiceserverrepo.onrender.com";
}

FileUploader::FileUploader(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{}

void FileUploader::uploadFiles(const QStringList& filePaths, const QString& folderName)
{
    QSettings settings;
    const int ownerId = settings.value("user_id").toInt();

    if (ownerId == 0) {
        emit uploadFailed("Пользователь не авторизован");
        return;
    }

    const QUrl url(QString("%1/folders/%2/%3/upload").arg(baseUrl()).arg(ownerId).arg(folderName));
    QNetworkRequest request(url);

    QHttpMultiPart *multiPart = new QHttpMultiPart(QHttpMultiPart::FormDataType);
    QMimeDatabase mimeDb;

    for (const QString& path : filePaths) {
        QFileInfo fileInfo(path);
        QFile* file = new QFile(path);
        if (!file->open(QIODevice::ReadOnly)) {
            qWarning() << "Не удалось открыть файл:" << path;
            delete file;
            continue;
        }

        QHttpPart filePart;
        filePart.setHeader(QNetworkRequest::ContentDispositionHeader,
                           QVariant(QString("form-data; name=\"files\"; filename=\"%1\"").arg(fileInfo.fileName())));
        filePart.setHeader(QNetworkRequest::ContentTypeHeader,
                           mimeDb.mimeTypeForFile(fileInfo).name());

        filePart.setBodyDevice(file);
        file->setParent(multiPart);
        multiPart->append(filePart);
    }

    QNetworkReply* reply = manager->post(request, multiPart);
    multiPart->setParent(reply);

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            emit uploadFailed(reply->errorString());
        } else {
            emit uploadSuccess();
        }
        reply->deleteLater();
    });
}
