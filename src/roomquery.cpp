#include "roomquery.h"
#include <QNetworkRequest>
#include <QNetworkReply>
#include <QJsonDocument>
#include <QJsonObject>
#include <QUrl>
#include <QDebug>

RoomQuery::RoomQuery(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{}

void RoomQuery::createRoom(const QString &subjectName,
                           const QString &folderName,
                           int duration,
                           const QString &roomCode,
                           const QString &userId)
{
    qDebug() << "Создание комнаты с параметрами:";
    qDebug() << "subjectName:" << subjectName;
    qDebug() << "folderName:" << folderName;
    qDebug() << "duration:" << duration;
    qDebug() << "roomCode:" << roomCode;
    qDebug() << "userId:" << userId;

    QUrl subjectUrl("https://practiceserverrepo.onrender.com/subject/" + subjectName);
    QNetworkRequest subjectRequest(subjectUrl);
    QNetworkReply* subjectReply = manager->get(subjectRequest);

    connect(subjectReply, &QNetworkReply::finished, this, [=]() {
        subjectReply->deleteLater();

        if (subjectReply->error() != QNetworkReply::NoError) {
            qDebug() << "Ошибка получения subject_id:" << subjectReply->errorString();
            emit roomCreationFailed("Ошибка получения subject_id: " + subjectReply->errorString());
            return;
        }

        int subjectId = QJsonDocument::fromJson(subjectReply->readAll()).object().value("id").toInt();
        qDebug() << "Получен subjectId:" << subjectId;

        // Запрашиваем folder
        QUrl folderUrl("https://practiceserverrepo.onrender.com/folders/" + userId + "/" + folderName);
        QNetworkRequest folderRequest(folderUrl);
        QNetworkReply* folderReply = manager->get(folderRequest);

        connect(folderReply, &QNetworkReply::finished, this, [=]() {
            folderReply->deleteLater();

            if (folderReply->error() != QNetworkReply::NoError) {
                qDebug() << "Ошибка получения folder_id:" << folderReply->errorString();
                emit roomCreationFailed("Ошибка получения folder_id: " + folderReply->errorString());
                return;
            }

            int folderId = QJsonDocument::fromJson(folderReply->readAll()).object().value("id").toInt();
            qDebug() << "Получен folderId:" << folderId;

            QJsonObject json;
            json["folder_id"] = folderId;
            json["subject_id"] = subjectId;
            json["user_id"] = userId;
            json["exam_duration"] = duration;
            json["code"] = roomCode;

            QNetworkRequest createRequest(QUrl("https://practiceserverrepo.onrender.com/rooms/create"));
            createRequest.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");
            QNetworkReply* createReply = manager->post(createRequest, QJsonDocument(json).toJson());

            connect(createReply, &QNetworkReply::finished, this, [=]() {
                createReply->deleteLater();

                if (createReply->error() != QNetworkReply::NoError) {
                    qDebug() << "Ошибка создания комнаты:" << createReply->errorString();
                    emit roomCreationFailed("Ошибка создания комнаты: " + createReply->errorString());
                } else {
                    QByteArray responseData = createReply->readAll();
                    qDebug() << "Ответ сервера:" << responseData;
                    QJsonDocument doc = QJsonDocument::fromJson(responseData);
                    QString code;

                    if (doc.isObject()) {
                        QJsonObject obj = doc.object();
                        code = obj["code"].toString();
                        qDebug() << "Комната создана, код:" << code;
                        emit roomCreated(code);
                    } else {
                        qDebug() << "Неверный формат ответа сервера";
                        emit roomCreationFailed("Неверный формат ответа сервера");
                    }
                }
            });
        });
    });
}

void RoomQuery::getSubjectByName(const QString &name) {
    QUrl url("https://practiceserverrepo.onrender.com/subject/" + name);
    QNetworkRequest request(url);
    QNetworkReply* reply = manager->get(request);

    connect(reply, &QNetworkReply::finished, this, [=]() {
        reply->deleteLater();

        if (reply->error() != QNetworkReply::NoError) {
            emit subjectRequestFailed(reply->errorString());
            return;
        }

        QJsonDocument doc = QJsonDocument::fromJson(reply->readAll());
        if (doc.isObject()) {
            emit subjectReceived(doc.object());
        } else {
            emit subjectRequestFailed("Неверный формат ответа сервера");
        }
    });
}
