#ifndef BANKQUERY_H
#define BANKQUERY_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QJsonArray>
#include <QJsonObject>

class BankQuery : public QObject
{
    Q_OBJECT
public:
    explicit BankQuery(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void getFolders(int ownerId);
    Q_INVOKABLE void createFolder(const QString &name, int subjectId, int themeId, int ownerId);
    Q_INVOKABLE void getFolderContents(int folderId);
    Q_INVOKABLE void uploadFiles(const QString &folderName, int ownerId, const QList<QByteArray> &filesData, const QStringList &fileNames);
    Q_INVOKABLE void deleteFile(int fileId);
    Q_INVOKABLE void deleteFolder(int folderId);
    Q_INVOKABLE void getSubject(int subjectId);
    Q_INVOKABLE void getSubjectFolders(int ownerId, const QString &subjectName);

signals:
    void foldersReceived(const QJsonArray &folders);
    void folderCreated(const QJsonObject &folder);
    void folderContentsReceived(const QJsonArray &contents);
    void filesUploaded();
    void fileDeleted();
    void folderDeleted();
    void subjectReceived(const QJsonObject &subject);
    void subjectFoldersReceived(const QJsonArray &folders);
    void errorOccurred(const QString &errorMsg);

private:
    QNetworkAccessManager* manager;

    static QString baseUrl();
    void handleNetworkError(QNetworkReply* reply);
};

#endif // BANKQUERY_H
