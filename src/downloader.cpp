#include "downloader.h"
#include <QNetworkRequest>
#include <QNetworkReply>
#include <QFile>
#include <QFileInfo>
#include <QDir>
#include <QJsonDocument>
#include <QJsonObject>
#include <QDebug>

Downloader::Downloader(QObject *parent) : QObject(parent) {
    manager = new QNetworkAccessManager(this);
}

void Downloader::getFolderIdAndDownload(const QString &roomCode, const QString &saveDir, QJSValue callback) {
    qDebug() << "[Downloader] Получен код комнаты:" << roomCode;

    QString getRoomUrl = "https://practiceserverrepo.onrender.com/rooms/get/" + roomCode;
    QNetworkRequest request{ QUrl(getRoomUrl) };

    QNetworkReply *reply = manager->get(request);

    connect(reply, &QNetworkReply::finished, this, [=]() mutable {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "[Downloader] Ошибка при запросе комнаты:" << reply->errorString();
            callback.call(QJSValueList{ QJSValue(false) });
            reply->deleteLater();
            return;
        }

        QByteArray response = reply->readAll();
        qDebug() << "[Downloader] Ответ от сервера:" << QString(response);

        QJsonDocument doc = QJsonDocument::fromJson(response);
        reply->deleteLater();

        if (!doc.isObject()) {
            qWarning() << "[Downloader] Ответ от сервера не является JSON-объектом";
            callback.call(QJSValueList{ QJSValue(false) });
            return;
        }

        QJsonObject obj = doc.object();

        if (obj.contains("details")) {
            qWarning() << "[Downloader] Ошибка от сервера:" << obj.value("details").toString();
            callback.call(QJSValueList{ QJSValue(false) });
            return;
        }

        QString folderId = QString::number(obj.value("folder_id").toInt());

        if (folderId.isEmpty()) {
            qWarning() << "[Downloader] Отсутствует folderId в ответе";
            callback.call(QJSValueList{ QJSValue(false) });
            return;
        }

        qDebug() << "[Downloader] Получен folderId:" << folderId;

        QString downloadUrl = "https://practiceserverrepo.onrender.com/download_folder/" + folderId;
        QString savePath = saveDir + "/" + folderId + ".zip";

        QNetworkRequest downloadRequest{ QUrl(downloadUrl) };
        QNetworkReply *downloadReply = manager->get(downloadRequest);

        connect(downloadReply, &QNetworkReply::finished, this, [=]() mutable {
            if (downloadReply->error() != QNetworkReply::NoError) {
                qWarning() << "[Downloader] Ошибка при скачивании архива:" << downloadReply->errorString();
                callback.call(QJSValueList{ QJSValue(false) });
                downloadReply->deleteLater();
                return;
            }

            QFile file(savePath);
            if (file.open(QIODevice::WriteOnly)) {
                file.write(downloadReply->readAll());
                file.close();
                qDebug() << "[Downloader] Архив успешно сохранён в:" << savePath;
                callback.call(QJSValueList{ QJSValue(true) });
            } else {
                qWarning() << "[Downloader] Ошибка открытия файла для записи:" << savePath;
                callback.call(QJSValueList{ QJSValue(false) });
            }

            downloadReply->deleteLater();
        });
    });
}
