TARGET = harbour-sailplayer
TEMPLATE = lib
CONFIG += qt plugin c++11
QT += declarative

HEADERS += src/sailplayerplugin.h
SOURCES += src/sailplayerplugin.cpp

LIBS += -Ltarget/release -lsailplayer
DESTDIR = qml/SailPlayer