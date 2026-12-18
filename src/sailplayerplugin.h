#ifndef SAILPLAYERPLUGIN_H
#define SAILPLAYERPLUGIN_H

#include <QObject>
#include <QStringList>
#include <QVariantList>

// Funkcje z Rusta (extern "C" bo Rust mówi po C)
extern "C" {
    char *scan_videos(const char *path);
    void free_string(char *s);
}

class SailPlayerBackend : public QObject {
    Q_OBJECT
public:
    explicit SailPlayerBackend(QObject *parent = nullptr) : QObject(parent) {}

    Q_INVOKABLE QVariantList videoList(const QString &folder) {
        QVariantList out;
        char *json = scan_videos(folder.toUtf8().constData());
        if (json) {
            // proste parsowanie: Rust zwraca JSON, Qt to ogarnia
            // (dokleimy QJsonArray w kolejnym kroku)
            free_string(json);
        }
        return out;
    }
};

#endif