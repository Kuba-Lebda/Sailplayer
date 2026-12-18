import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1

Page {
    id: mainPage
    allowedOrientations: Orientation.All

    FolderListModel {
        id: folderModel
        folder: "file:///home/nemo/Videos"   // jak pusto: ls ~/ | grep -i wid
        nameFilters: ["*.mp4", "*.mkv", "*.avi", "*.mov", "*.webm"]
        showDirs: false
        sortField: FolderListModel.Name
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: header.height + grid.height + Theme.paddingLarge

        Column {
            id: header
            width: parent.width
            PageHeader { title: qsTr("SailPlayer") }
            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                visible: folderModel.count === 0
                wrapMode: Text.Wrap
                color: Theme.secondaryHighlightColor
                text: qsTr("Brak wideo w folderze.\nPopraw ścieżkę 'folder' w MainPage.qml")
            }
        }

        GridView {
            id: grid
            anchors.top: header.bottom
            width: parent.width
            height: Math.max(300, folderModel.count * 130)
            cellWidth: width / 2
            cellHeight: cellWidth * 0.62
            model: folderModel
            interactive: false

            delegate: Item {
                width: grid.cellWidth
                height: grid.cellHeight
                Rectangle {
                    anchors.fill: parent
                    anchors.margins: Theme.paddingSmall
                    color: "#0d0d10"; radius: 10
                    Label {
                        anchors.centerIn: parent
                        width: parent.width - 16
                        text: fileName
                        elide: Text.ElideMiddle
                        horizontalAlignment: Text.AlignHCenter
                        color: Theme.primaryColor
                        fontSize: Theme.fontSizeTiny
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
}