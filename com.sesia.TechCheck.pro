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
    src/filedownloader.cpp \
    src/fileuploader.cpp \
    src/listsquery.cpp \
    src/main.cpp \
    src/roomquery.cpp \
    src/roomjoinquery.cpp
    src/checkinquery.cpp \
    src/roomquery.cpp \
    src/downloader.cpp \
    src/main.cpp

HEADERS += \
    src/accountquery.h \
    src/appsettings.h \
    src/bankquery.h \
    src/camerahandler.h \
    src/filedownloader.h \
    src/fileuploader.h \
    src/listsquery.h \
    src/roomquery.h \
    src/roomjoinquery.h
    src/checkinquery.h \
    src/roomquery.h \
    src/listsquery.h \
    src/downloader.h

DISTFILES += \
    rpm/com.sesia.TechCheck.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/com.sesia.TechCheck.ts \
    translations/com.sesia.TechCheck-ru.ts \
