#include "downloader.h"
#include <QNetworkReply>
#include <QFile>
#include <QDir>
#include <QStandardPaths>
#include <QJSValue>

Downloader::Downloader(QObject *parent)
    : QObject(parent) {}

void Downloader::download(const QString &url, const QString &savePath, QJSValue callback) {
    QNetworkRequest request(url);
    QNetworkReply *reply = m_manager.get(request);

    QObject::connect(reply, &QNetworkReply::finished, this, [=]() mutable {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Download failed:" << reply->errorString();
            callback.call(QJSValueList{ QJSValue(false) });
            reply->deleteLater();
            return;
        }

        QFile file(savePath);
        if (!file.open(QIODevice::WriteOnly)) {
            qWarning() << "Cannot open file for writing:" << savePath;
            callback.call(QJSValueList{ QJSValue(false) });
            reply->deleteLater();
            return;
        }

        file.write(reply->readAll());
        file.close();
        callback.call(QJSValueList{ QJSValue(true) });
        reply->deleteLater();
    });
}
