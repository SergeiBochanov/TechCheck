#ifndef ACCOUNTQUERY_H
#define ACCOUNTQUERY_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>

class AccountQuery : public QObject
{
    Q_OBJECT
public:
    explicit AccountQuery(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void registerUser(const QString &fio,
                                  const QString &email,
                                  const QString &password,
                                  const QString &role);
    Q_INVOKABLE void loginUser(const QString &email,
                               const QString &password);
    Q_INVOKABLE void setUserGroup(const QString &groupName);

signals:
    void loginSuccess(const QString &role);
    void registerSuccess(const QString &role);
    void groupSetSuccess();

private:
    QNetworkAccessManager* manager;
};

#endif // ACCOUNTQUERY_H
