#include "filedownloader.h"
#include <QStandardPaths>
#include <QDir>
#include <QFile>
#include <QDebug>
#include <QUrl>
#include <QSettings>

FileDownloader::FileDownloader(QObject *parent) : QObject(parent) {
    connect(&m_manager, &QNetworkAccessManager::finished,
            this, &FileDownloader::onDownloadFinished);
}

void FileDownloader::downloadFile(const QString &url, const QString &fileName) {
    // Определим, абсолютный ли путь
    if (QDir::isAbsolutePath(fileName)) {
        m_currentFilePath = fileName;
    } else {
        QString downloadsDir = QStandardPaths::writableLocation(QStandardPaths::DownloadLocation);
        QDir().mkpath(downloadsDir);
        m_currentFilePath = downloadsDir + "/" + fileName;
    }

    qDebug() << "[Downloader] Saving to:" << m_currentFilePath;

    QUrl qurl(url);
    if (!qurl.isValid()) {
        emit downloadFailed("Invalid URL");
        return;
    }

    QNetworkRequest request(qurl);
    m_manager.get(request);
    qDebug() << "[Downloader] Started download from URL:" << url;
}

void FileDownloader::onDownloadFinished(QNetworkReply *reply) {
    qDebug() << "[Downloader] Download finished. Status:" << reply->error();

    if (reply->error() != QNetworkReply::NoError) {
        emit downloadFailed(reply->errorString());
        reply->deleteLater();
        return;
    }

    QFile file(m_currentFilePath);
    if (file.open(QIODevice::WriteOnly)) {
        file.write(reply->readAll());
        file.close();
        qDebug() << "[Downloader] File written successfully to:" << m_currentFilePath;
        QSettings settings;
        settings.setValue("lastDownloadedFile", m_currentFilePath);
        emit fileDownloaded(m_currentFilePath);
    } else {
        qDebug() << "[Downloader] Failed to open file for writing:" << m_currentFilePath
                 << "Error:" << file.errorString();
        emit downloadFailed("Cannot open file for writing: " + file.errorString());
    }

    reply->deleteLater();
}
