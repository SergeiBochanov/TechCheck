#ifndef FILEUPLOADER_H
#define FILEUPLOADER_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QHttpMultiPart>

class FileUploader : public QObject
{
    Q_OBJECT
public:
    explicit FileUploader(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void uploadFiles(const QStringList& filePaths, const QString& folderName);

signals:
    void uploadSuccess();
    void uploadFailed(const QString& error);

private:
    QNetworkAccessManager* manager;
};

#endif // FILEUPLOADER_H
