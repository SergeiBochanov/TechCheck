#ifndef DOWNLOADER_H
#define DOWNLOADER_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QFile>
#include <QJSValue>

class Downloader : public QObject {
    Q_OBJECT
public:
    explicit Downloader(QObject *parent = nullptr);

    Q_INVOKABLE void getFolderIdAndDownload(const QString &roomCode, const QString &saveDir, QJSValue callback);

private:
    QNetworkAccessManager *manager;
};

#endif
