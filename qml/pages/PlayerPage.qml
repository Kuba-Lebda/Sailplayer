import QtQuick 2.0
import Sailfish.Silica 1.0
import QtMultimedia 5.6

Page {
    id: playerPage
    property string videoPath: ""
    allowedOrientations: Orientation.All

    Video {
        id: video
        anchors.fill: parent
        source: videoPath
        autoPlay: false
        fillMode: VideoOutput.PreserveAspectFit
        onStatusChanged: console.log("SailPlayer: status =", status)
        onPlaybackStateChanged: console.log("SailPlayer: stan =", playbackState)
    }

    Label {
        anchors.centerIn: parent
        visible: video.playbackState !== MediaPlayer.PlayingState
        text: qsTr("Dotknij, aby odtworzyć")
        color: Theme.primaryColor
    }

    MouseArea {
        anchors.fill: parent
        onClicked: video.play()
    }
}