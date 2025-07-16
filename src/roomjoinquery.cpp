#include "roomjoinquery.h"

#include <QNetworkRequest>
#include <QUrl>
#include <QDebug>
#include <QJsonDocument>
#include <QJsonObject>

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

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Вход в комнату - ошибка:" << reply->errorString();
            emit roomJoinFailed(reply->errorString());
        } else {
            QByteArray response = reply->readAll();
            qDebug() << "Вход в комнату - ответ:" << response;

            QJsonDocument doc = QJsonDocument::fromJson(response);
            if (doc.isObject()) {
                QJsonObject obj = doc.object();
                if (obj.value("ok").toBool() && obj.contains("download_url")) {
                    emit roomJoinSuccess(obj["download_url"].toString());
                } else {
                    emit roomJoinFailed("Сервер вернул некорректный ответ.");
                }
            } else {
                emit roomJoinFailed("Невозможно разобрать ответ от сервера.");
            }
        }
        reply->deleteLater();
    });

    qDebug() << "Отправлен GET-запрос на вход в комнату с кодом:" << code << "и userId:" << userId;
}
