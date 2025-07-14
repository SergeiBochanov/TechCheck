import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: cameraSubmissionPage
    allowedOrientations: Orientation.All

    Rectangle {
        anchors.fill: parent
        color: "white"
        z: -1
    }

    Column {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            width: parent.width
            height: Screen.height * 0.12
            color: "#13335A"

            Label {
                text: qsTr("Убедитесь, что все записи четко видны перед отправкой")
                anchors.centerIn: parent
                width: parent.width * 0.9
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: Theme.fontSizeMedium
                    weight: Font.Bold
                }
            }
        }

        Rectangle {
            width: parent.width
            height: width * 1.414
            color: "lightgray"
            border.color: "gray"
            border.width: 1

            Label {
                anchors.centerIn: parent
                text: qsTr("Превью камеры")
                color: "gray"
            }
        }

        Item {
            width: parent.width
            height: Screen.height * 0.2

            MouseArea {
                id: cameraButton
                width: parent.width * 0.23
                height: width
                anchors.centerIn: parent
                onClicked: console.log("Кнопка камеры нажата")

                Image {
                    source: "../assets/Group11.png"
                    anchors.centerIn: parent
                    width: parent.width
                    height: width
                }
            }
        }
    }
}
