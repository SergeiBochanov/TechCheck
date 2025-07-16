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
    Q_PROPERTY(QString userGroupId READ userGroup NOTIFY userGroupChanged)
    Q_PROPERTY(QString roomThemeId    READ roomThemeId    NOTIFY roomThemeIdChanged)
    Q_PROPERTY(QString roomOwnerId    READ roomOwnerId    NOTIFY roomOwnerIdChanged)
    Q_PROPERTY(QString roomSubjectId  READ roomSubjectId  NOTIFY roomSubjectIdChanged)

    Q_PROPERTY(QString lastDownloadedFile READ lastDownloadedFile NOTIFY lastDownloadedFileChanged)
    Q_PROPERTY(QString userGroupId READ userGroupId NOTIFY userGroupIdChanged)
    Q_PROPERTY(QString roomThemeId READ roomThemeId NOTIFY roomThemeIdChanged)
    Q_PROPERTY(QString roomOwnerId READ roomOwnerId NOTIFY roomOwnerIdChanged)
    Q_PROPERTY(QString roomSubjectId READ roomSubjectId NOTIFY roomSubjectIdChanged)

public:
    explicit AppSettings(QObject *parent = nullptr);

    QString userId() const;
    QString userRole() const;
    QString userFio() const;
    QString userEmail() const;
    QString userGroup() const;
    QString userGroupId() const;
    QString roomThemeId() const;
    QString roomOwnerId() const;
    QString roomSubjectId() const;
    QString lastDownloadedFile() const;
    QString userGroupId() const;
    QString roomThemeId() const;
    QString roomOwnerId() const;
    QString roomSubjectId() const;

    Q_INVOKABLE void reload();

signals:
    void userIdChanged();
    void userRoleChanged();
    void userFioChanged();
    void userEmailChanged();
    void userGroupChanged();
    void userGroupIdChanged();
    void roomThemeIdChanged();
    void roomOwnerIdChanged();
    void roomSubjectIdChanged();
    void lastDownloadedFileChanged();
    void userGroupIdChanged();
    void roomThemeIdChanged();
    void roomOwnerIdChanged();
    void roomSubjectIdChanged();

private:
    QSettings settings;
};

#endif // APPSETTINGS_H
