import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: assignmentViewPage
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
            height: Screen.height * 0.09
            color: "#13335A"

            Label {
                text: qsTr("Дискретная математика.\nКонтрольная работа №2")
                anchors.centerIn: parent
                width: parent.width - 2 * Theme.horizontalPageMargin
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
            height: Screen.height * 0.09
            color: "white"

            Column {
                anchors.fill: parent
                anchors.margins: Theme.paddingLarge
                spacing: Theme.paddingMedium

                Label {
                    text: qsTr("Ваш вариант: 24")
                    color: "#13335A"
                    font {
                        family: "Montserrat"
                        pixelSize: Theme.fontSizeMedium
                        weight: Font.Bold
                    }
                }

                Label {
                    text: qsTr("Осталось времени: 00:22:43")
                    color: "#13335A"
                    font {
                        family: "Montserrat"
                        pixelSize: Theme.fontSizeMedium
                        weight: Font.Bold
                    }
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.77
            color: "#DAECEC"
            radius: 35

            Column {
                width: parent.width
                anchors.centerIn: parent
                spacing: Theme.paddingLarge

                Row {
                    width: parent.width - 3 * Theme.horizontalPageMargin
                    spacing: Theme.paddingLarge * 2.5
                    anchors.horizontalCenter: parent.horizontalCenter

                    Row {
                        spacing: Theme.paddingSmall
                        Button {
                            width: Theme.itemSizeSmall
                            height: Theme.itemSizeSmall
                            text: "−"
                            color: "#13335A"
                            onClicked: console.log("Клик!")
                        }

                        Button {
                            width: Theme.itemSizeSmall
                            height: Theme.itemSizeSmall
                            text: "+"
                            color: "#13335A"
                            onClicked: console.log("Клик!")
                        }
                    }

                    Row {
                        spacing: Theme.paddingSmall
                        Button {
                            width: Theme.itemSizeSmall * 0.75
                            height: Theme.itemSizeSmall
                            text: "◀"
                            color: "#13335A"
                            onClicked: console.log("Клик!")
                        }

                        Rectangle {
                            width: Theme.itemSizeMedium
                            height: Theme.itemSizeSmall
                            color: "white"

                            Label {
                                text: "1/5"
                                anchors.verticalCenter: parent.verticalCenter
                                horizontalAlignment: Text.AlignHCenter
                                width: parent.width * 0.8
                                color: "#13335A"
                            }
                        }

                        Button {
                            width: Theme.itemSizeSmall * 0.75
                            height: Theme.itemSizeSmall
                            text: "▶"
                            color: "#13335A"
                            onClicked: console.log("Клик!")
                        }
                    }

                    Row {
                        Button {
                            width: Theme.itemSizeSmall
                            height: Theme.itemSizeSmall
                            text: "✕"
                            color: "#13335A"
                            onClicked: console.log("Клик!")
                        }
                    }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 3 * Theme.horizontalPageMargin
                    height: width * 1.414
                    color: "lightgray"
                    border.color: "gray"
                    border.width: 1

                    Label {
                        anchors.centerIn: parent
                        text: qsTr("Содержание задания")
                        color: "gray"
                    }
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 3 * Theme.horizontalPageMargin
                    height: Theme.itemSizeMedium
                    radius: height * 0.32
                    color: "#13335A"

                    Label {
                        text: qsTr("Завершить")
                        anchors.centerIn: parent
                        color: "white"
                        font {
                            family: "Montserrat"
                            pixelSize: Theme.fontSizeMedium
                            weight: Font.Bold
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("Кнопка Завершить нажата")
                        }
                    }
                }
            }
        }
    }
}
