#ifndef ROOMQUERY_H
#define ROOMQUERY_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QString>
#include <QJsonObject>

class RoomQuery : public QObject
{
    Q_OBJECT
public:
    explicit RoomQuery(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void createRoom(const QString &subjectName,
                               const QString &folderName,
                               int duration,
                               const QString &roomCode,
                               const QString &userId);
    Q_INVOKABLE void getSubjectByName(const QString &name);

signals:
    void roomCreated(const QString &code);
    void roomCreationFailed(const QString &error);
    void subjectReceived(const QJsonObject &subject);
    void subjectRequestFailed(const QString &error);

private:
    QNetworkAccessManager* manager;
};

#endif // ROOMQUERY_H
