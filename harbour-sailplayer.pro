TARGET = harbour-sailplayer
TEMPLATE = app
CONFIG += qt c++11 link_pkgconfig
QT += quick declarative
PKGCONFIG += sailfishapp
SOURCES += src/main.cpp