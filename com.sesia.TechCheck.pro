TARGET = com.sesia.TechCheck

CONFIG += \
    auroraapp

PKGCONFIG += \

SOURCES += \
    src/accountquery.cpp \
    src/appsettings.cpp \
    src/bankquery.cpp \
    src/fileuploader.cpp \
    src/listsquery.cpp \
    src/main.cpp \

HEADERS += \
    src/accountquery.h \
    src/appsettings.h \
    src/bankquery.h \
    src/fileuploader.h \
    src/listsquery.h

DISTFILES += \
    qml/pages/FolderContentsPage.qml \
    qml/pages/TempMenu.qml \
    rpm/com.sesia.TechCheck.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/com.sesia.TechCheck.ts \
    translations/com.sesia.TechCheck-ru.ts \
