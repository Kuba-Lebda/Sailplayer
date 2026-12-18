#include <QGuiApplication>
#include <QQuickView>
#include <QQmlEngine>
#include <QUrl>

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);
    QQuickView view;
    view.engine()->addImportPath("/usr/share/harbour-sailplayer/qml");
    view.setSource(QUrl::fromLocalFile(
        "/usr/share/harbour-sailplayer/qml/harbour-sailplayer.qml"));
    view.show();
    return app.exec();
}