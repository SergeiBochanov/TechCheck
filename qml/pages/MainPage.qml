import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: welcomePage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color backgroundColor: "white"
    property color textColor: primaryColor
    property color buttonColor: primaryColor
    property color buttonTextColor: "white"

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    Rectangle {
        anchors.fill: parent
        color: backgroundColor
    }

    Item {
        id: container
        anchors.centerIn: parent
        width: parent.width * 0.99
        height: parent.height * 0.99

        Column {
            id: centerGroup
            width: parent.width
            anchors.centerIn: parent
            spacing: scaledSize(20)

            Label {
                id: welcomeText
                text: "Добро пожаловать!"
                width: parent.width * 0.9
                anchors.horizontalCenter: parent.horizontalCenter
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(40)
                    letterSpacing: 0
                    weight: Font.Bold
                }
                color: textColor
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            Image {
                id: techCheckIcon
                source: "../assets/iconTechCheck.png"
                width: parent.width * 0.9
                height: width
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
            }
        }

        BackgroundItem {
            id: startButton
            width: parent.width * 0.925
            height: scaledSize(100)
            anchors {
                horizontalCenter: parent.horizontalCenter
                bottom: parent.bottom
                bottomMargin: scaledSize(30)
            }

            Rectangle {
                anchors.fill: parent
                radius: height * 0.24
                color: buttonColor

                Label {
                    text: "Старт"
                    anchors.centerIn: parent
                    color: buttonTextColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                        letterSpacing: 0
                        weight: Font.Bold
                    }
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: pageStack.push(Qt.resolvedUrl("LoginFormPage.qml"), PageStackAction.Immediate)
                }
            }
        }
    }
}
