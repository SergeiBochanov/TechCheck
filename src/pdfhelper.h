#pragma once

#include <QObject>
#include <QStringList>
#include <QNetworkAccessManager>
#include <QFile>
#include <QUrl>

class PdfHelper : public QObject
{
    Q_OBJECT
public:
    explicit PdfHelper(QObject *parent = nullptr);

    Q_INVOKABLE void createAndSendPdf(const QStringList &urls);

signals:
    void pdfCreated(const QString &pdfPath);
    void pdfCreateError(const QString &error);
    void pdfSent();
    void pdfSendError(const QString &error);

private:
    void sendPdf(const QString &pdfPath);
    void uploadToFolder(const QStringList &filePaths,
                        const QString &folderName,
                        int ownerId,
                        bool retrying);
    void createFolderThenUpload(const QString &folderName,
                                int ownerId);

    QString m_pdfPath;
    QNetworkAccessManager *m_manager;
};
