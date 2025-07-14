#include "listsquery.h"

#include <QNetworkRequest>
#include <QNetworkReply>
#include <QJsonDocument>
#include <QJsonArray>
#include <QDebug>
#include <QSettings>

static QString baseUrl() {
    return "https://practiceserverrepo.onrender.com";
}

ListsQuery::ListsQuery(QNetworkAccessManager* manager, QObject *parent)
    : QObject(parent), manager(manager)
{}

void ListsQuery::fetchGroupsList()
{
    QNetworkRequest request(QUrl(baseUrl() + "/groups_list"));
    QNetworkReply* reply = manager->get(request);

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Ошибка при получении списка групп:" << reply->errorString();
        } else {
            QByteArray response = reply->readAll();
            QJsonDocument doc = QJsonDocument::fromJson(response);
            QStringList groups;

            if (doc.isArray()) {
                const QJsonArray arr = doc.array();
                for (const QJsonValue &v : arr) {
                    groups.append(v.toString());
                }
            }
            emit groupsListReceived(groups);
        }
        reply->deleteLater();
    });
}

void ListsQuery::fetchSubjectsList()
{
    QNetworkRequest request(QUrl(baseUrl() + "/subjects_list"));
    QNetworkReply* reply = manager->get(request);

    connect(reply, &QNetworkReply::finished, this, [this, reply]() {
        if (reply->error() != QNetworkReply::NoError) {
            qWarning() << "Ошибка при получении списка предметов:" << reply->errorString();
            emit subjectsListReceived(QStringList());
        } else {
            QByteArray response = reply->readAll();
            QJsonDocument doc = QJsonDocument::fromJson(response);
            QStringList subjects;

            if (doc.isArray()) {
                const QJsonArray arr = doc.array();
                for (const QJsonValue &v : arr) {
                    subjects.append(v.toString());
                }
            }
            emit subjectsListReceived(subjects);
        }
        reply->deleteLater();
    });
}
