import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: bankPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color dividerColor: "#E0E0E0"
    property color warningColor: "#E72E50"
    property color confirmColor: "#00E64E"

    property int activeMenuIndex: 1
    property bool showDeleteDialog: false

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    Rectangle {
        anchors.fill: parent
        color: "white"
    }

    Rectangle {
        id: header
        width: parent.width
        height: scaledSize(120)
        color: primaryColor

        Label {
            text: "Банк заданий"
            anchors {
                left: parent.left
                leftMargin: Theme.paddingLarge * scaleFactor
                verticalCenter: parent.verticalCenter
            }
            color: "white"
            font {
                family: "Montserrat"
                pixelSize: scaledSize(36)
                weight: Font.Bold
            }
        }
    }

    Column {
        id: mainContent
        width: parent.width * 0.94
        anchors {
            top: header.bottom
            topMargin: Theme.paddingLarge * scaleFactor
            horizontalCenter: parent.horizontalCenter
            bottom: footer.top
        }
        spacing: Theme.paddingLarge * scaleFactor

        Rectangle {
            id: taskContainer
            width: parent.width
            height: scaledSize(296)
            radius: scaledSize(32)
            color: secondaryColor

            Column {
                width: parent.width
                height: parent.height

                Item {
                    width: parent.width
                    height: scaledSize(80)

                    Label {
                        id: subjectLabel
                        text: "Геометрия"
                        anchors {
                            left: parent.left
                            leftMargin: Theme.paddingLarge * scaleFactor
                            verticalCenter: parent.verticalCenter
                        }
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.DemiBold
                        }
                    }

                    Row {
                        anchors {
                            right: parent.right
                            rightMargin: Theme.paddingLarge * scaleFactor
                            verticalCenter: parent.verticalCenter
                        }
                        spacing: Theme.paddingMedium * scaleFactor

                        Image {
                            source: "../assets/edit_icon.png"
                            width: scaledSize(52)
                            height: width
                        }

                        Image {
                            source: "../assets/trash_icon.png"
                            width: scaledSize(62)
                            height: width

                            MouseArea {
                                anchors.fill: parent
                                onClicked: showDeleteDialog = true
                            }
                        }
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            right: parent.right
                            bottom: parent.bottom
                        }
                        height: scaledSize(4)
                        color: "#AAC0C0"
                    }
                }

                Row {
                    width: parent.width
                    height: parent.height - scaledSize(80)
                    spacing: 0

                    Column {
                        width: parent.width / 3
                        height: parent.height
                        spacing: (Theme.paddingSmall * scaleFactor)/2

                        Image {
                            source: "../assets/papka.png"
                            width: scaledSize(141)
                            height: width
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Label {
                            text: "КР 05.05.2025"
                            color: primaryColor
                            font {
                                family: "Montserrat"
                                pixelSize: scaledSize(18)
                                weight: Font.DemiBold
                            }
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    Item {
                        width: parent.width / 3
                        height: parent.height
                    }

                    Item {
                        width: parent.width / 3
                        height: parent.height
                    }
                }
            }
        }
    }

    Rectangle {
        id: deleteDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: dialogColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showDeleteDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: dialogColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Удалить группу \"" + subjectLabel.text + "\"?"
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
                spacing: Theme.paddingLarge * scaleFactor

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
                        onClicked: showDeleteDialog = false
                    }
                }

                Label {
                    text: "Да"
                    color: confirmColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.DemiBold
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            taskContainer.destroy()
                            showDeleteDialog = false
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: footer
        width: parent.width
        height: scaledSize(150)
        anchors.bottom: parent.bottom
        color: "white"

        Rectangle {
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
            }
            height: 3
            color: primaryColor
        }

        Row {
            anchors {
                fill: parent
                topMargin: scaledSize(10)
                bottomMargin: scaledSize(48)
                leftMargin: scaledSize(32)
                rightMargin: scaledSize(32)
            }
            spacing: scaledSize(64)

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor

                Image {
                    source: "../assets/upload_inactive.png"
                    width: scaledSize(70)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

                    Label {
                        text: "Загрузить"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "задания"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("UploadTasksPage.qml"))
                    }
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor

                Image {
                    source: "../assets/bank_inactive.png"
                    width: scaledSize(70)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

                    Label {
                        text: "Банк"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "заданий"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("TaskBankPage.qml"))
                    }
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: -scaledSize(1.5)

                Image {
                    source: "../assets/room_inactive.png"
                    width: scaledSize(75)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

                    Label {
                        text: "Новая"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "комната"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("CreateRoomPage.qml"))
                    }
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: scaledSize(7.5)

                Image {
                    source: "../assets/check_inactive.png"
                    width: scaledSize(65)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

                    Label {
                        text: "Проверить"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "решения"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("CheckTaskPage.qml"))
                    }
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: scaledSize(12.5)

                Image {
                    source: "../assets/profile_inactive.png"
                    width: scaledSize(60)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Label {
                    text: "Профиль"
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    color: inactiveColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(14)
                    }
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("TeacherProfilePage.qml"))
                    }
                }
            }
        }
    }
}
