import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: page
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color warningColor: "#E72E50"
    property color confirmColor: "#00E64E"
    property bool showSubmitDialog: false
    property real scaleFactor: Math.min(width / 576, height / 1280)

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    Rectangle {
        anchors.fill: parent
        color: "white"
        z: -1
    }

    Column {
        anchors.fill: parent
        spacing: Theme.paddingLarge

        Rectangle {
            width: parent.width
            height: Screen.height * 0.09
            color: primaryColor

            Label {
                text: "Дискретная математика. \nКонтрольная работа №2"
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
                spacing: Theme.paddingLarge

                Label {
                    text: "Осталось времени: 00:02:43\n(досрочно)"
                    color: primaryColor
                    font {
                        family: "Montserrat"
                        pixelSize: Theme.fontSizeMedium
                        weight: Font.Bold
                    }
                }

                Label {
                    text: "Загруженные файлы:"
                    color: primaryColor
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
            height: Screen.height * 0.6
            color: "white"

            Grid {
                columns: 2
                spacing: Theme.paddingLarge
                width: parent.width * 0.8
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.margins: Theme.paddingLarge
                anchors.fill: parent

                Repeater {
                    model: 4
                    Rectangle {
                        width: parent.width * 0.5 - Theme.paddingMedium
                        height: width * 1.414
                        color: primaryColor
                        opacity: 0.8

                        Label {
                            anchors.centerIn: parent
                            text: (index + 1) + "    ×"
                            font.pixelSize: Theme.fontSizeLarge
                        }
                    }
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.13
            radius: height * 0.2
            color: secondaryColor

            Row {
                anchors.centerIn: parent
                anchors.margins: Theme.paddingLarge
                spacing: Theme.paddingLarge * 1.2

                Rectangle {
                    width: parent.width * 0.37
                    height: Theme.itemSizeMedium
                    color: secondaryColor

                    Label {
                        text: "Вернуться"
                        anchors.centerIn: parent
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: Theme.fontSizeMedium
                            weight: Font.Medium
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("Кнопка вернуться нажата")
                        }
                    }
                }

                MouseArea {
                    width: Theme.itemSizeMedium
                    height: Theme.itemSizeMedium
                    anchors.verticalCenter: parent.verticalCenter

                    Image {
                        source: "../assets/Group7.png"
                        anchors.centerIn: parent
                        width: parent.width
                        height: width
                    }

                    onClicked: {
                        console.log("Кнопка камеры нажата")
                    }
                }

                Rectangle {
                    width: parent.width * 0.37
                    height: Theme.itemSizeMedium
                    color: secondaryColor

                    Label {
                        text: "Отправить"
                        anchors.centerIn: parent
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: Theme.fontSizeMedium
                            weight: Font.Medium
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            showSubmitDialog = true
                        }
                    }
                }
            }
        }
    }

    // Диалог подтверждения отправки
    Rectangle {
        id: submitDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: submitColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showSubmitDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: submitColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Вы готовы отправить решение сейчас?"
                width: parent.width
                wrapMode: Text.Wrap
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(28)
                    weight: Font.DemiBold
                }
                horizontalAlignment: Text.AlignLeft
            }

            Row {
                anchors.right: parent.right
                spacing: Theme.paddingLarge * 2 * scaleFactor

                Label {
                    text: "Отмена"
                    color: warningColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.DemiBold
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: showSubmitDialog = false
                    }
                }

                Label {
                    text: "Отправить"
                    color: confirmColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.DemiBold
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("Решение отправлено")
                            showSubmitDialog = false
                            // Здесь можно добавить логику отправки решения
                        }
                    }
                }
            }
        }
    }
}
