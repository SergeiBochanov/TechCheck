#ifndef APPSETTINGS_H
#define APPSETTINGS_H

#include <QObject>
#include <QSettings>

class AppSettings : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString userId READ userId NOTIFY userIdChanged)
    Q_PROPERTY(QString userRole READ userRole NOTIFY userRoleChanged)
    Q_PROPERTY(QString userFio READ userFio NOTIFY userFioChanged)
    Q_PROPERTY(QString userEmail READ userEmail NOTIFY userEmailChanged)
    Q_PROPERTY(QString userGroup READ userGroup NOTIFY userGroupChanged)
    Q_PROPERTY(QString lastDownloadedFile READ lastDownloadedFile NOTIFY lastDownloadedFileChanged)

public:
    explicit AppSettings(QObject *parent = nullptr);

    QString userId() const;
    QString userRole() const;
    QString userFio() const;
    QString userEmail() const;
    QString userGroup() const;
    QString lastDownloadedFile() const;

    Q_INVOKABLE void reload();

signals:
    void userIdChanged();
    void userRoleChanged();
    void userFioChanged();
    void userEmailChanged();
    void userGroupChanged();
    void lastDownloadedFileChanged();

private:
    QSettings settings;
};

#endif // APPSETTINGS_H
