import QtQuick 2.0
import Sailfish.Silica 1.0
import QtMultimedia 5.6

Page {
    id: mainPage

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: grid.height

        Column {
            width: parent.width

            PageHeader {
                title: qsTr("SailPlayer")
            }

            Grid {
                id: grid
                width: parent.width
                columns: 3
                spacing: Theme.paddingSmall

                Repeater {
                    model: videoModel

                    delegate: Item {
                        width: (parent.width - 4 * Theme.paddingSmall) / 3
                        height: width * 0.75

                        Rectangle {
                            anchors.fill: parent
                            color: Theme.highlightBackgroundColor
                            radius: Theme.paddingSmall

                            Label {
                                anchors.centerIn: parent
                                text: model.name
                                fontSizeMode: Text.Fit
                                horizontalAlignment: Text.AlignHCenter
                                color: Theme.primaryColor
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                pageStack.push(Qt.resolvedUrl("PlayerPage.qml"), {
                                    videoPath: model.path
                                })
                            }
                        }
                    }
                }
            }
        }
    }

    ListModel {
        id: videoModel
    }

    Component.onCompleted: {
        // Tu wywołamy funkcję Rust skanującą katalog
        // Na razie hardcoded ścieżka
        loadVideos("/home/nemo/Videos")
    }

    function loadVideos(path) {
        // Placeholder - tu podłączymy Rust przez C++ plugin
        console.log("Scanning:", path)
    }
}

Button {
    text: "Test odtwarzania"
    onClicked: pageStack.push(Qt.resolvedUrl("PlayerPage.qml"),
        { videoPath: "file:///home/nemo/Videos/test.mp4" })
}