#include "checkinquery.h"

#include <QJsonObject>
#include <QJsonDocument>
#include <QNetworkRequest>
#include <QDebug>
#include <QSettings>

static QString baseUrl() {
    return "https://practiceserverrepo.onrender.com";
}

CheckInQuery::CheckInQuery(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{}

void CheckInQuery::checkInUser(const QString &date,
                              int rowNumber,
                              int seatNumber)
{
    QSettings settings;
    int userId = settings.value("user_id").toInt();
    int groupId = settings.value("user_group_id").toInt();

    QJsonObject json;
    json["datetime"] = date;
    json["group_id"] = groupId;
    json["user_id"] = userId;
    json["row_number"] = rowNumber;
    json["seat_number"] = seatNumber;

    qDebug() << "Дата: " << date << "| Группа: " << groupId << "| Пользователь: " << userId << "| Ряд: " << rowNumber << "| Сиденье: " << seatNumber;

    QNetworkRequest request(QUrl(baseUrl() + "/attend"));
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QNetworkReply* reply = manager->post(request, QJsonDocument(json).toJson());

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Ошибка при отметке присутствия:" << reply->errorString();
            emit checkInFailed(reply->errorString());
        } else {
            QByteArray response = reply->readAll();
            qDebug() << "Ответ сервера при отметке:" << response;

            if (response.trimmed().isEmpty()) {
                qDebug() << "Отметка успешна (пустой ответ)";
                emit checkInSuccess();
                reply->deleteLater();
                return;
            }

            QJsonParseError parseError;
            QJsonDocument doc = QJsonDocument::fromJson(response, &parseError);

            if (parseError.error != QJsonParseError::NoError) {
                qWarning() << "Ошибка разбора JSON:" << parseError.errorString();
                emit checkInFailed("Некорректный ответ сервера");
                reply->deleteLater();
                return;
            }

            if (!doc.isObject()) {
                qWarning() << "Ответ сервера не является JSON-объектом";
                emit checkInFailed("Некорректный формат ответа сервера");
                reply->deleteLater();
                return;
            }

            QJsonObject obj = doc.object();

            if (obj.contains("details")) {
                QString error = obj["details"].toString("Ошибка сервера");
                qWarning() << "Ошибка сервера (details):" << error;
                emit checkInFailed(error);
                reply->deleteLater();
                return;
            }

            if (obj.value("success").toBool()) {
                qDebug() << "Присутствие успешно зафиксировано (success=true)";
                emit checkInSuccess();
            } else {
                QString error = obj.value("error").toString("Неизвестная ошибка сервера");
                qWarning() << "Ошибка сервера:" << error;
                emit checkInFailed(error);
            }
        }

        reply->deleteLater();
    });
}
