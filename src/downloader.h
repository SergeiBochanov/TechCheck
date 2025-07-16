#pragma once
#include <QObject>
#include <QNetworkAccessManager>
#include <QJSValue>

class Downloader : public QObject {
    Q_OBJECT
public:
    explicit Downloader(QObject *parent = nullptr);

    Q_INVOKABLE void download(const QString &url, const QString &savePath, QJSValue callback);

private:
    QNetworkAccessManager m_manager;
};
