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

QString AppSettings::userGroupId() const {
    return settings.value("user_group_id", "").toString();
}

QString AppSettings::roomThemeId() const {
    return settings.value("room_theme_id", "").toString();
}


QString AppSettings::roomOwnerId() const {
    return settings.value("room_owner_id", "").toString();
}

QString AppSettings::roomSubjectId() const {
    return settings.value("room_subject_id", "").toString();
}

void AppSettings::reload() {
    emit userIdChanged();
    emit userRoleChanged();
    emit userFioChanged();
    emit userEmailChanged();
    emit userGroupChanged();
    emit lastDownloadedFileChanged();
    emit userGroupIdChanged();
    emit roomThemeIdChanged();
    emit roomOwnerIdChanged();
    emit roomSubjectIdChanged();
}
