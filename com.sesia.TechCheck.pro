TARGET = com.sesia.TechCheck

CONFIG += \
    auroraapp

PKGCONFIG += \

QT += multimedia

SOURCES += \
    src/accountquery.cpp \
    src/appsettings.cpp \
    src/bankquery.cpp \
    src/camerahandler.cpp \
    src/fileuploader.cpp \
    src/listsquery.cpp \
    src/main.cpp \
    src/roomquery.cpp

HEADERS += \
    src/accountquery.h \
    src/appsettings.h \
    src/bankquery.h \
    src/camerahandler.h \
    src/fileuploader.h \
    src/listsquery.h \
    src/roomquery.h

DISTFILES += \
    qml/pages/FolderContentsPage.qml \
    rpm/com.sesia.TechCheck.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/com.sesia.TechCheck.ts \
    translations/com.sesia.TechCheck-ru.ts \
