import QtQuick 2.0
import Sailfish.Silica 1.0
import "pages"

ApplicationWindow {
  id: app

  PythonHandler {
    id: python
  }

  initialPage: Component {
    MainPage {
    }
  }

  cover: Component {
    CoverPage {
    }
  }

  Component.onCompleted: {
    Qt.application.name = "kuba";
    Qt.application.organization = "app.qml";
  }
}
