#include "accountquery.h"

#include <QJsonObject>
#include <QJsonDocument>
#include <QNetworkRequest>
#include <QDebug>
#include <QSettings>

static QString baseUrl() {
    return "https://practiceserverrepo.onrender.com";
}

AccountQuery::AccountQuery(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{}

void AccountQuery::registerUser(const QString &fio,
                                const QString &email,
                                const QString &password,
                                const QString &role)
{
    QJsonObject json;
    json["fio"] = fio;
    json["email"] = email;
    json["password"] = password;
    json["role"] = role;
    json["group_id"] = QJsonValue::Null;

    QNetworkRequest request(QUrl(baseUrl() + "/register"));
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QNetworkReply* reply = manager->post(request, QJsonDocument(json).toJson());

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Регистрация - ошибка:" << reply->errorString();
        } else {
            QByteArray response = reply->readAll();
            qDebug() << "Регистрация - ответ:" << response;

            QJsonDocument doc = QJsonDocument::fromJson(response);
            if (doc.isObject()) {
                QJsonObject userObj = doc.object();

                if (userObj.contains("id") && userObj.contains("email") && userObj.contains("fio")) {
                    int userId = userObj["id"].toInt();
                    QString fio = userObj["fio"].toString();
                    QString email = userObj["email"].toString();
                    QString role = userObj["role"].toString();

                    QSettings settings;
                    settings.setValue("user_id", userId);
                    settings.setValue("user_fio", fio);
                    settings.setValue("user_email", email);
                    settings.setValue("user_role", role);

                    qDebug() << "User сохранён: ID =" << userId << ", FIO =" << fio;

                    emit registerSuccess(role);
                } else {
                    qWarning() << "Ошибка регистрации: не хватает нужных полей.";
                }
            }
        }
        reply->deleteLater();
    });
}

void AccountQuery::loginUser(const QString &email, const QString &password)
{
    QJsonObject json;
    json["email"] = email;
    json["password"] = password;

    QNetworkRequest request(QUrl(baseUrl() + "/login"));
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QNetworkReply* reply = manager->post(request, QJsonDocument(json).toJson());

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Вход - ошибка:" << reply->errorString();
        } else {
            QByteArray response = reply->readAll();
            qDebug() << "Вход - ответ:" << response;

            QJsonDocument doc = QJsonDocument::fromJson(response);
            if (doc.isObject()) {
                QJsonObject obj = doc.object();

                if (obj.value("ok").toBool() && obj.contains("user")) {
                    QJsonObject userObj = obj["user"].toObject();

                    int userId = userObj["id"].toInt();
                    QString fio = userObj["fio"].toString();
                    QString email = userObj["email"].toString();
                    QString role = userObj["role"].toString();

                    QSettings settings;
                    settings.setValue("user_id", userId);
                    settings.setValue("user_fio", fio);
                    settings.setValue("user_email", email);
                    settings.setValue("user_role", role);

                    if (userObj.contains("group_id")) {
                        int groupId = userObj["group_id"].toInt();
                        settings.setValue("user_group_id", groupId);

                        QNetworkRequest groupRequest(QUrl(baseUrl() + QString("/get_group/%1").arg(groupId)));
                        groupRequest.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

                        QNetworkReply* groupReply = manager->get(groupRequest);
                        connect(groupReply, &QNetworkReply::finished, this, [this, groupReply]() {
                            QSettings settings;
                            if (groupReply->error() == QNetworkReply::NoError) {
                                QByteArray groupResponse = groupReply->readAll();
                                QJsonDocument groupDoc = QJsonDocument::fromJson(groupResponse);
                                if (groupDoc.isObject()) {
                                    QJsonObject groupObj = groupDoc.object();
                                    QString groupName = groupObj["name"].toString();
                                    settings.setValue("user_group", groupName);
                                    qDebug() << "Название группы получено:" << groupName;
                                }
                            } else {
                                qWarning() << "Ошибка при получении группы:" << groupReply->errorString();
                            }
                            groupReply->deleteLater();
                        });
                    }

                    emit loginSuccess(role);
                } else {
                    qWarning() << "Ответ сервера не содержит user или вход неудачен.";
                }
            }
        }
        reply->deleteLater();
    });
}

void AccountQuery::setUserGroup(const QString &groupName)
{
    QSettings settings;
    int userId = settings.value("user_id").toInt();

    QString url = QString("%1/set_group/%2/%3").arg(baseUrl()).arg(userId).arg(groupName);

    QNetworkRequest request((QUrl(url)));
    request.setHeader(QNetworkRequest::ContentTypeHeader, "application/json");

    QNetworkReply* reply = manager->post(request, QByteArray());

    connect(reply, &QNetworkReply::finished, this, [this, reply, groupName]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Ошибка при установке группы:" << reply->errorString();
        } else {
            qDebug() << "Группа успешно установлена:" << reply->readAll();

            QSettings settings;
            settings.setValue("user_group", groupName);
            emit groupSetSuccess();
        }
        reply->deleteLater();
    });
}

