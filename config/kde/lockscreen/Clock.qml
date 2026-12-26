import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects

Item {
    id: clockRoot
    property string timeStr: Qt.formatTime(new Date(), "HH:mm")
    property string dateStr: Qt.formatDate(new Date(), "dddd, d MMMM")

    implicitWidth: clockCol.implicitWidth
    implicitHeight: clockCol.implicitHeight

    FontLoader {
        id: frukturFont
        source: "file:///usr/share/fonts/truetype/fruktur/Fruktur-Regular.ttf"
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            var now = new Date()
            clockRoot.timeStr = Qt.formatTime(now, "HH:mm")
            clockRoot.dateStr = Qt.formatDate(now, "dddd, d MMMM")
        }
    }

    Column {
        id: clockCol
        anchors.centerIn: parent
        spacing: 4

        Item {
            width: timeBase.implicitWidth
            height: timeBase.implicitHeight
            anchors.horizontalCenter: parent.horizontalCenter

            Text {
                id: timeBase
                text: clockRoot.timeStr
                font.family: frukturFont.status === FontLoader.Ready ? frukturFont.name : "Fruktur"
                font.pixelSize: 132
                color: "white"
                visible: false
            }

            LinearGradient {
                id: glassGrad
                anchors.fill: timeBase
                start: Qt.point(0, 0)
                end: Qt.point(0, height)
                visible: false
                gradient: Gradient {
                    GradientStop { position: 0.0; color: Qt.rgba(1, 1, 1, 0.58) }
                    GradientStop { position: 0.45; color: Qt.rgba(0.92, 0.86, 1.0, 0.28) }
                    GradientStop { position: 1.0; color: Qt.rgba(1, 1, 1, 0.48) }
                }
            }

            OpacityMask {
                anchors.fill: timeBase
                source: glassGrad
                maskSource: timeBase
            }

            Text {
                anchors.fill: timeBase
                text: clockRoot.timeStr
                font.family: frukturFont.status === FontLoader.Ready ? frukturFont.name : "Fruktur"
                font.pixelSize: 132
                color: "transparent"
                style: Text.Outline
                styleColor: Qt.rgba(1, 1, 1, 0.35)
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: clockRoot.dateStr
            font.family: "Noto Sans"
            font.pixelSize: 18
            color: Qt.rgba(1, 1, 1, 0.82)
        }
    }
}
