import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1

Page {
    id: mainPage
    allowedOrientations: Orientation.All

    FolderListModel {
        id: folderModel
        folder: "file:///home/defaultuser/Videos/Default"
        nameFilters: ["*.mp4", "*.mkv", "*.avi", "*.mov", "*.webm"]
        showDirs: false
        sortField: FolderListModel.Name
    }

    SilicaGridView {
        id: grid
        anchors.fill: parent
        cellWidth: width / 3
        cellHeight: cellWidth
        model: folderModel

        header: Column {
            width: parent.width
            PageHeader { title: qsTr("SailPlayer") }
            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                visible: folderModel.count === 0
                wrapMode: Text.Wrap
                color: Theme.secondaryHighlightColor
                text: qsTr("Brak wideo w folderze.")
            }
        }

        delegate: Item {
            width: grid.cellWidth
            height: grid.cellHeight

            Rectangle {
                anchors.fill: parent
                anchors.margins: 2
                color: "#0d0d10"
                radius: 6
                clip: true

                Image {
                    anchors.fill: parent
                    source: "image://nemoThumbnail/" + filePath
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                    sourceSize.width: grid.cellWidth      // ← nowe
                    sourceSize.height: grid.cellHeight 
                }

                Rectangle {
                    anchors.bottom: parent.bottom
                    width: parent.width
                    height: 24
                    color: "#99000000"
                    Label {
                        anchors.centerIn: parent
                        width: parent.width - 8
                        text: fileName
                        elide: Text.ElideMiddle
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: Theme.fontSizeExtraSmall
                        color: "#ffffff"
                    }
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: pageStack.push(Qt.resolvedUrl("PlayerPage.qml"),
                                          { videoPath: fileURL })
            }
        }
    }
}