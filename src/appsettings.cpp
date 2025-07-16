#include "appsettings.h"

AppSettings::AppSettings(QObject *parent) : QObject(parent), settings() {}

QString AppSettings::userId() const {
    return settings.value("user_id", "").toString();
}

QString AppSettings::userRole() const {
    return settings.value("user_role", "").toString();
}

QString AppSettings::userFio() const {
    return settings.value("user_fio", "").toString();
}

QString AppSettings::userEmail() const {
    return settings.value("user_email", "").toString();
}

QString AppSettings::userGroup() const {
    return settings.value("user_group", "").toString();
}

QString AppSettings::lastDownloadedFile() const {
    return settings.value("lastDownloadedFile", "").toString();
}

void AppSettings::reload() {
    emit userIdChanged();
    emit userRoleChanged();
    emit userFioChanged();
    emit userEmailChanged();
    emit userGroupChanged();
    emit lastDownloadedFileChanged();
}
