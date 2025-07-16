#include "roomjoinquery.h"

#include <QNetworkRequest>
#include <QUrl>
#include <QDebug>
#include <QJsonDocument>
#include <QJsonObject>
#include <QSettings>

RoomJoinQuery::RoomJoinQuery(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{}

void RoomJoinQuery::joinRoom(const QString &code, int userId)
{
    QUrl url(QString("https://practiceserverrepo.onrender.com/rooms/%1/%2")
             .arg(code)
             .arg(userId));
    QNetworkRequest request(url);

    QNetworkReply* reply = manager->get(request);

    connect(reply, &QNetworkReply::finished, this, [=]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Вход в комнату - ошибка:" << reply->errorString();
            emit roomJoinFailed(reply->errorString());
            reply->deleteLater();
            return;
        }

        QByteArray response = reply->readAll();
        qDebug() << "Вход в комнату - ответ:" << response;

        QJsonDocument doc = QJsonDocument::fromJson(response);
        if (!doc.isObject()) {
            emit roomJoinFailed("Невозможно разобрать ответ от сервера.");
            reply->deleteLater();
            return;
        }

        QJsonObject obj = doc.object();
        if (!obj.value("ok").toBool() || !obj.contains("download_url")) {
            emit roomJoinFailed("Сервер вернул некорректный ответ.");
            reply->deleteLater();
            return;
        }

        const QString downloadUrl = obj["download_url"].toString();
        reply->deleteLater();

        QUrl getRoomUrl(QString("https://practiceserverrepo.onrender.com/rooms/get/%1").arg(code));
        QNetworkRequest roomRequest(getRoomUrl);

        QNetworkReply* roomReply = manager->get(roomRequest);
        connect(roomReply, &QNetworkReply::finished, this, [=]() {
            if (roomReply->error() != QNetworkReply::NoError) {
                qWarning() << "Ошибка получения данных комнаты:" << roomReply->errorString();
                emit roomJoinFailed("Не удалось получить данные комнаты");
            } else {
                QByteArray roomData = roomReply->readAll();
                qDebug() << "Данные комнаты:" << roomData;

                QJsonDocument roomDoc = QJsonDocument::fromJson(roomData);
                if (roomDoc.isObject()) {
                    QJsonObject roomObj = roomDoc.object();
                    QSettings settings;

                    settings.setValue("room_theme_id", QString::number(roomObj["folder_id"].toInt()));
                    settings.setValue("room_subject_id", QString::number(roomObj["subject_id"].toInt()));
                    settings.setValue("room_owner_id", QString::number(roomObj["user_id"].toInt()));
                }
            }

            roomReply->deleteLater();

            // В любом случае — сигнал успешного входа
            emit roomJoinSuccess(downloadUrl);
        });
    });

    qDebug() << "Отправлен GET-запрос на вход в комнату с кодом:" << code << "и userId:" << userId;
}
