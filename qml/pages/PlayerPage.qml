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
        autoPlay: true
        fillMode: VideoOutput.PreserveAspectFit

        onError: console.log("GStreamer error:", errorString)
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            if (video.playbackState === MediaPlayer.PlayingState)
                video.pause()
            else
                video.play()
        }
    }

    // Pasek postępu
    Slider {
        id: seekSlider
        anchors.bottom: parent.bottom
        width: parent.width
        minimumValue: 0
        maximumValue: video.duration
        value: video.position
        onDownChanged: if (!down) video.seek(value)
    }
}