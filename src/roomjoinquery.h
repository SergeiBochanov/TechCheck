#ifndef ROOMJOINQUERY_H
#define ROOMJOINQUERY_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>

class RoomJoinQuery : public QObject
{
    Q_OBJECT
public:
    explicit RoomJoinQuery(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void joinRoom(const QString &code, int userId);

signals:
    void roomJoinSuccess(const QString &fileUrl);
    void roomJoinFailed(const QString &error);

private:
    QNetworkAccessManager* manager;
};

#endif // ROOMJOINQUERY_H
