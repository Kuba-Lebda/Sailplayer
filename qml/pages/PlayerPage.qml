import QtQuick 2.0
import Sailfish.Silica 1.0
import QtMultimedia 5.6

Page {
    id: playerPage
    property string videoPath

    Rectangle {
        anchors.fill: parent
        color: "black"

        Video {
            id: videoPlayer
            anchors.fill: parent
            source: videoPath
            autoPlay: true

            onError: {
                console.log("GStreamer error:", errorString)
                // Tu dorobimy fallback na VLC
            }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (videoPlayer.playbackState === MediaPlayer.PlayingState) {
                    videoPlayer.pause()
                } else {
                    videoPlayer.play()
                }
            }
        }
    }
}