#ifndef FILEUPLOADER_H
#define FILEUPLOADER_H

#include <QObject>
#include <QStringList>

class QNetworkAccessManager;
class ListsQuery;

class FileUploader : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString subjectName READ subjectName WRITE setSubjectName NOTIFY subjectNameChanged)

public:
    explicit FileUploader(QNetworkAccessManager* manager, QObject *parent = nullptr);

    QString subjectName() const;
    void setSubjectName(const QString& subjectName);

    void setListsQuery(ListsQuery* query);

    Q_INVOKABLE void uploadFiles(const QStringList& filePaths, const QString& folderName);

signals:
    void subjectNameChanged();
    void uploadSuccess();
    void uploadFailed(const QString& errorString);

private:
    void getSubjectId(const QStringList& filePaths, const QString& folderName, int ownerId);
    void createFolder(int ownerId, const QString& folderName, int subjectId, const QStringList& filePaths, bool startUploadAfterCreate);
    void doUpload(const QStringList& filePaths, const QString& folderName, int ownerId, bool retrying = false);

private:
    QNetworkAccessManager* manager;
    ListsQuery* listsQuery = nullptr;

    QString m_subjectName;
    int m_subjectId = 0;
};

#endif // FILEUPLOADER_H
