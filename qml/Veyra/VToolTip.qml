// Unified enterprise tooltip component (Linear / Apple dark pill styling).
import QtQuick
import QtQuick.Controls

ToolTip {
    id: tip
    leftPadding: 10
    rightPadding: 10
    topPadding: 6
    bottomPadding: 6
    margins: 8

    background: Rectangle {
        z: -1
        radius: 8
        color: Theme.light ? Qt.rgba(1, 1, 1, 0.97)
             : Theme.dusk  ? Qt.rgba(0.125, 0.115, 0.21, 0.96)
                           : Qt.rgba(0.115, 0.118, 0.14, 0.96)
        border.width: 1
        border.color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.10) : Qt.rgba(1, 1, 1, 0.12)
        Rectangle {
            z: -1
            anchors.fill: parent
            anchors.topMargin: 1
            anchors.bottomMargin: -2
            anchors.leftMargin: -1
            anchors.rightMargin: -1
            radius: 9
            color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.07) : Qt.rgba(0, 0, 0, 0.28)
        }
    }

    contentItem: Text {
        z: 2
        text: tip.text
        color: Theme.t1
        font.family: Theme.fontUi
        font.pixelSize: Theme.fsSmall
        font.weight: Font.Normal
        renderType: Theme.textRender
        wrapMode: Text.Wrap
    }

    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; duration: Theme.d(110); easing.type: Easing.OutCubic }
    }
    exit: Transition {
        NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; duration: Theme.d(80); easing.type: Easing.OutCubic }
    }
}
