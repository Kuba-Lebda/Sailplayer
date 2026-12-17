import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
  id: main_page

  Connections {
    target: python
    onReady: {
      python.call('backend.backend_object.hello', [], function (result) {
        message_label.text = result;
      });
    }
  }

  SilicaFlickable {
    anchors.fill: parent
    contentHeight: column.height

    Column {
      id: column
      width: parent.width

      PageHeader {
        title: qsTr("SailPlayer")
      }

      Label {
        id: message_label
        x: Theme.horizontalPageMargin
        width: parent.width - 2 * x
        wrapMode: Text.Wrap
        text: qsTr("Loading...")
      }
    }
  }
}
