#include "bankquery.h"
#include <QNetworkRequest>
#include <QJsonDocument>
#include <QHttpMultiPart>
#include <QHttpPart>
#include <QDebug>

QString BankQuery::baseUrl() {
    return QStringLiteral("https://practiceserverrepo.onrender.com");
}

BankQuery::BankQuery(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{ }

void BankQuery::getFolders(int ownerId) {
    QUrl url(QString("%1/get_folders/%2").arg(baseUrl()).arg(ownerId));
    QNetworkRequest request(url);
    QNetworkReply* reply = manager->get(request);

    qDebug() << "Sending GET request to:" << url;

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in getFolders:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }

        QByteArray responseData = reply->readAll();
        qDebug() << "Response from getFolders:" << responseData;

        QJsonDocument doc = QJsonDocument::fromJson(responseData);
        if (!doc.isArray()) {
            qDebug() << "Invalid response format in getFolders";
            emit errorOccurred("Неверный формат ответа на getFolders");
        } else {
            qDebug() << "Folders received successfully";
            emit foldersReceived(doc.array());
        }
        reply->deleteLater();
    });
}

void BankQuery::createFolder(const QString &name, int subjectId, int themeId, int ownerId) {
    QUrl url(QString("%1/folders/create").arg(baseUrl()));
    QNetworkRequest request(url);
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QJsonObject json;
    json["name"] = name;
    json["subject_id"] = subjectId;
    json["theme_id"] = themeId;
    json["owner_id"] = ownerId;

    QByteArray jsonData = QJsonDocument(json).toJson();
    qDebug() << "Sending POST request to:" << url << "with data:" << jsonData;

    QNetworkReply* reply = manager->post(request, jsonData);

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in createFolder:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }

        QByteArray responseData = reply->readAll();
        qDebug() << "Response from createFolder:" << responseData;

        QJsonDocument doc = QJsonDocument::fromJson(responseData);
        if (!doc.isObject()) {
            qDebug() << "Invalid response format in createFolder";
            emit errorOccurred("Неверный формат ответа на createFolder");
        } else {
            qDebug() << "Folder created successfully";
            emit folderCreated(doc.object());
        }
        reply->deleteLater();
    });
}

void BankQuery::getFolderContents(int folderId) {
    QUrl url(QString("%1/folders/contents/%2").arg(baseUrl()).arg(folderId));
    QNetworkRequest request(url);
    QNetworkReply* reply = manager->get(request);

    qDebug() << "Sending GET request to:" << url;

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in getFolderContents:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }

        QByteArray responseData = reply->readAll();
        qDebug() << "Response from getFolderContents:" << responseData;

        QJsonDocument doc = QJsonDocument::fromJson(responseData);
        if (!doc.isArray()) {
            qDebug() << "Invalid response format in getFolderContents";
            emit errorOccurred("Неверный формат ответа на getFolderContents");
        } else {
            qDebug() << "Folder contents received successfully";
            emit folderContentsReceived(doc.array());
        }
        reply->deleteLater();
    });
}

void BankQuery::uploadFiles(const QString &folderName, int ownerId, const QList<QByteArray> &filesData, const QStringList &fileNames) {
    if (filesData.size() != fileNames.size()) {
        qDebug() << "Error: Number of files and file names do not match";
        emit errorOccurred("Количество файлов и имен не совпадает");
        return;
    }

    QUrl findFolderUrl(QString("%1/folders/%2/%3").arg(baseUrl()).arg(ownerId).arg(folderName));
    QNetworkRequest findFolderRequest(findFolderUrl);

    qDebug() << "Sending GET request to find folder:" << findFolderUrl;

    QNetworkReply* findReply = manager->get(findFolderRequest);
    connect(findReply, &QNetworkReply::finished, this, [=]() {
        if (findReply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in findFolder:" << findReply->errorString();
            handleNetworkError(findReply);
            findReply->deleteLater();
            return;
        }

        QByteArray responseData = findReply->readAll();
        qDebug() << "Response from findFolder:" << responseData;

        QJsonDocument doc = QJsonDocument::fromJson(responseData);
        if (!doc.isObject()) {
            qDebug() << "Folder not found when uploading files";
            emit errorOccurred("Папка не найдена при загрузке файлов");
            findReply->deleteLater();
            return;
        }

        QJsonObject folderObj = doc.object();
        int folderId = folderObj["id"].toInt();
        if (folderId == 0) {
            qDebug() << "Invalid folder ID";
            emit errorOccurred("Некорректный ID папки");
            findReply->deleteLater();
            return;
        }
        findReply->deleteLater();

        QHttpMultiPart* multiPart = new QHttpMultiPart(QHttpMultiPart::FormDataType);
        for (int i = 0; i < filesData.size(); ++i) {
            QHttpPart filePart;
            filePart.setHeader(QNetworkRequest::ContentDispositionHeader,
                               QString("form-data; name=\"files\"; filename=\"%1\"").arg(fileNames[i]));
            filePart.setBody(filesData[i]);
            multiPart->append(filePart);
        }

        QUrl uploadUrl(QString("%1/folders/%2/%3/upload").arg(baseUrl()).arg(ownerId).arg(folderName));
        QNetworkRequest uploadRequest(uploadUrl);

        qDebug() << "Sending POST request to upload files to:" << uploadUrl;

        QNetworkReply* uploadReply = manager->post(uploadRequest, multiPart);
        multiPart->setParent(uploadReply);

        connect(uploadReply, &QNetworkReply::finished, this, [this, uploadReply]() {
            if (uploadReply->error() != QNetworkReply::NoError) {
                qDebug() << "Error in uploadFiles:" << uploadReply->errorString();
                handleNetworkError(uploadReply);
                uploadReply->deleteLater();
                return;
            }
            qDebug() << "Files uploaded successfully";
            emit filesUploaded();
            uploadReply->deleteLater();
        });
    });
}

void BankQuery::deleteFile(int fileId) {
    QUrl url(QString("%1/files/%2").arg(baseUrl()).arg(fileId));
    QNetworkRequest request(url);

    qDebug() << "Sending DELETE request to:" << url;

    QNetworkReply* reply = manager->deleteResource(request);

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in deleteFile:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }
        qDebug() << "File deleted successfully";
        emit fileDeleted();
        reply->deleteLater();
    });
}

void BankQuery::deleteFolder(int folderId) {
    QUrl url(QString("%1/folders/%2").arg(baseUrl()).arg(folderId));
    QNetworkRequest request(url);

    qDebug() << "Sending DELETE request to:" << url;

    QNetworkReply* reply = manager->deleteResource(request);

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in deleteFolder:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }
        qDebug() << "Folder deleted successfully";
        emit folderDeleted();
        reply->deleteLater();
    });
}

void BankQuery::handleNetworkError(QNetworkReply* reply) {
    QString errorMsg = QString("Network error: %1").arg(reply->errorString());
    qWarning() << errorMsg;
    emit errorOccurred(errorMsg);
}

void BankQuery::getSubject(int subjectId) {
    QUrl url(QString("%1/get_subject/%2").arg(baseUrl()).arg(subjectId));
    QNetworkRequest request(url);
    QNetworkReply* reply = manager->get(request);

    qDebug() << "Sending GET request to:" << url;

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in getSubject:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }

        QByteArray responseData = reply->readAll();
        qDebug() << "Response from getSubject:" << responseData;

        QJsonDocument doc = QJsonDocument::fromJson(responseData);
        if (!doc.isObject()) {
            qDebug() << "Invalid response format in getSubject";
            emit errorOccurred("Неверный формат ответа на getSubject");
        } else {
            qDebug() << "Subject received successfully";
            emit subjectReceived(doc.object());
        }
        reply->deleteLater();
    });
}

void BankQuery::getSubjectFolders(int ownerId, const QString &subjectName) {
    QUrl url(QString("%1/subject/folders/%2/%3").arg(baseUrl()).arg(ownerId).arg(subjectName));
    QNetworkRequest request(url);
    QNetworkReply* reply = manager->get(request);

    qDebug() << "Sending GET request to:" << url;

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qDebug() << "Error in getSubjectFolders:" << reply->errorString();
            handleNetworkError(reply);
            reply->deleteLater();
            return;
        }

        QByteArray responseData = reply->readAll();
        qDebug() << "Response from getSubjectFolders:" << responseData;

        QJsonDocument doc = QJsonDocument::fromJson(responseData);
        if (!doc.isArray()) {
            qDebug() << "Invalid response format in getSubjectFolders";
            emit errorOccurred("Неверный формат ответа на getSubjectFolders");
        } else {
            qDebug() << "Subject folders received successfully";
            emit subjectFoldersReceived(doc.array());
        }
        reply->deleteLater();
    });
}
