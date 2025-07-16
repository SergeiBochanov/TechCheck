#ifndef FILEDOWNLOADER_H
#define FILEDOWNLOADER_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QFile>
#include <QStandardPaths>
#include <QDir>

class FileDownloader : public QObject
{
    Q_OBJECT
public:
    explicit FileDownloader(QObject *parent = nullptr);

    Q_INVOKABLE void downloadFile(const QString &url, const QString &fileName);

signals:
    void fileDownloaded(const QString &localPath);
    void downloadFailed(const QString &error);

private slots:
    void onDownloadFinished(QNetworkReply *reply);

private:
    QNetworkAccessManager m_manager;
    QString m_currentFilePath;
};

#endif // FILEDOWNLOADER_H
