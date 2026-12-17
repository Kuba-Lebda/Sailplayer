import QtQuick 2.0
import Sailfish.Silica 1.0
import "pages"

ApplicationWindow {
  id: app

  initialPage: Component {
    MainPage {}
  }

  cover: Component {
    CoverPage {}
  }

  Component.onCompleted: {
    Qt.application.name = "harbour-sailplayer";
    Qt.application.organization = "harbour";
  }
}