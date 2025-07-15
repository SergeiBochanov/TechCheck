#ifndef CHECKINQUERY_H
#define CHECKINQUERY_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>

class CheckInQuery : public QObject
{
    Q_OBJECT
public:
    explicit CheckInQuery(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void checkInUser(const QString &date,
                            int rowNumber,
                            int seatNumber);

signals:
    void checkInSuccess();
    void checkInFailed(const QString &error);

private:
    QNetworkAccessManager* manager;
};

#endif // CHECKINQUERY_H
