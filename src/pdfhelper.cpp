#include "pdfhelper.h"

#include <QStandardPaths>
#include <QDir>
#include <QPdfWriter>
#include <QPainter>
#include <QImage>
#include <QFile>
#include <QFileInfo>
#include <QUrl>
#include <QSettings>
#include <QJsonObject>
#include <QJsonDocument>
#include <QNetworkRequest>
#include <QNetworkReply>
#include <QHttpMultiPart>
#include <QHttpPart>
#include <QMimeDatabase>
#include <QDebug>

static QString asciiTranslit(const QString &s) {
    const QString rus  = "абвгдеёжзийклмнопрстуфхцчшщъыьэюя";
    const QString lat  = "abvgdeezziyklmnoprstufhccss_y_eua";
    
    QString out;
    out.reserve(s.size());
    for (QChar qc : s) {
        QChar lc = qc.toLower();
        int idx = rus.indexOf(lc);
        if (idx != -1) {
            QString repl = lat.mid(idx, 1);
            out += qc.isUpper() ? repl.toUpper() : repl;
        }
        else if (qc.unicode() < 128) {
            out += qc;
        }
        else {
            out += '_';
        }
    }
    return out;
}

static QString baseUrl() {
    return QStringLiteral("https://practiceserverrepo.onrender.com");
}

PdfHelper::PdfHelper(QObject *parent)
    : QObject(parent)
    , m_manager(new QNetworkAccessManager(this))
{
}

void PdfHelper::createAndSendPdf(const QStringList &urls)
{
    QSettings s;

    QString rawFio   = s.value("user_fio").toString();
    QString rawGroup = s.value("user_group").toString();
    QString fio   = asciiTranslit(rawFio).replace(' ', '_');
    QString group = asciiTranslit(rawGroup).replace(' ', '_');

    if (fio.isEmpty() || group.isEmpty()) {
        emit pdfCreateError("Не удалось получить ФИО или группу из настроек");
        return;
    }

    QString timePrefix = QTime::currentTime().toString("HHmm");
    QString fileName = timePrefix + "_" + fio + "_" + group + ".pdf";

    QString docsPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    if (docsPath.isEmpty()) {
        emit pdfCreateError("Не удалось получить путь к Documents");
        return;
    }

    QDir().mkpath(docsPath);
    QString pdfPath = docsPath + QDir::separator() + fileName;

    QPdfWriter writer(pdfPath);
    writer.setPageSize(QPageSize(QPageSize::A4));
    writer.setResolution(72);
    QPainter painter(&writer);
    if (!painter.isActive()) {
        emit pdfCreateError("Не удалось запустить QPainter");
        return;
    }

    for (int i = 0; i < urls.size(); ++i) {
        QString local = QUrl(urls[i]).toLocalFile();
        QImage img(local);
        if (!img.isNull()) {
            QTransform rotator;
            rotator.rotate(90);
            img = img.transformed(rotator);
            QSizeF page(writer.width(), writer.height());
            img = img.scaled(page.toSize(), Qt::KeepAspectRatio, Qt::SmoothTransformation);
            QPointF center((page.width() - img.width()) / 2, (page.height() - img.height()) / 2);
            painter.drawImage(center, img);
        }
        if (i + 1 < urls.size())
            writer.newPage();
    }

    painter.end();

    emit pdfCreated(pdfPath);

    sendPdf(pdfPath);
}

void PdfHelper::sendPdf(const QString &pdfPath)
{
    QSettings s;
    int ownerId = s.value("room_owner_id").toInt();
    int themeId = s.value("room_theme_id").toInt();
    int groupId = s.value("user_group_id").toInt();

    if (ownerId == 0 || themeId == 0 || groupId == 0) {
        emit pdfSendError("Недостаточно данных для отправки PDF");
        return;
    }

    QString folderName = QString("%1_%2").arg(groupId).arg(themeId);
    m_pdfPath = pdfPath;

    uploadToFolder({pdfPath}, folderName, ownerId, false);
}

void PdfHelper::uploadToFolder(const QStringList &filePaths,
                               const QString &folderName,
                               int ownerId,
                               bool retrying)
{
    QHttpMultiPart *multiPart = new QHttpMultiPart(QHttpMultiPart::FormDataType);
    QMimeDatabase mimeDb;

    for (const QString &path : filePaths) {
        QFileInfo fi(path);
        QFile *file = new QFile(path);
        if (!file->open(QIODevice::ReadOnly)) {
            qWarning() << "PdfHelper: не удалось открыть файл:" << path;
            delete file;
            continue;
        }

        QHttpPart part;
        QString safeName = QUrl::toPercentEncoding(fi.fileName());
        part.setHeader(QNetworkRequest::ContentDispositionHeader,
                    QString("form-data; name=\"files\"; filename=\"%1\"").arg(safeName));
        part.setHeader(QNetworkRequest::ContentTypeHeader, mimeDb.mimeTypeForFile(fi).name());
        part.setBodyDevice(file);
        file->setParent(multiPart);
        multiPart->append(part);
    }

    QUrl url(QString("%1/folders/%2/%3/upload").arg(baseUrl(), QString::number(ownerId), folderName));
    QNetworkRequest request(url);

    QNetworkReply *reply = m_manager->post(request, multiPart);
    multiPart->setParent(reply);

    connect(reply, &QNetworkReply::finished, this, [=]() {
        QByteArray body = reply->readAll();
        int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();

        if (reply->error() == QNetworkReply::NoError && status >= 200 && status < 300) {
            emit pdfSent();
        } else if (status == 404 && !retrying) {
            createFolderThenUpload(folderName, ownerId);
        } else {
            qDebug() << "Ошибка загрузки PDF. Код:" << status << "Ошибка:" << reply->errorString();
            qDebug() << "Ответ сервера:" << QString::fromUtf8(body);
            emit pdfSendError(QString("Ошибка загрузки: %1 (код %2)\n%3")
                              .arg(reply->errorString())
                              .arg(status)
                              .arg(QString::fromUtf8(body)));
        }

        reply->deleteLater();
    });
}

void PdfHelper::createFolderThenUpload(const QString &folderName, int ownerId)
{
    QSettings s;
    int subjectId = s.value("room_subject_id").toInt();
    int themeId   = s.value("room_theme_id").toInt();

    if (subjectId == 0 || themeId == 0) {
        emit pdfSendError("Недостаточно данных для создания папки (subject_id/theme_id)");
        return;
    }

    QJsonObject json;
    json["name"] = folderName;
    json["owner_id"] = ownerId;
    json["subject_id"] = subjectId;
    json["theme_id"] = themeId;

    QNetworkRequest req(QUrl(baseUrl() + "/folders/create"));
    req.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QNetworkReply *reply = m_manager->post(req, QJsonDocument(json).toJson());

    connect(reply, &QNetworkReply::finished, this, [=]() {
        QByteArray body = reply->readAll();
        int code = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();

        if (reply->error() == QNetworkReply::NoError && code >= 200 && code < 300) {
            uploadToFolder({m_pdfPath}, folderName, ownerId, true);
        } else {
            qDebug() << "Ошибка создания папки. Код:" << code << "Ошибка:" << reply->errorString();
            qDebug() << "Ответ сервера:" << QString::fromUtf8(body);
            emit pdfSendError(QString("Ошибка создания папки: %1\n%2")
                              .arg(reply->errorString())
                              .arg(QString::fromUtf8(body)));
        }

        reply->deleteLater();
    });
}
