import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: checkSolutionsPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color dividerColor: "#E0E0E0"

    property int activeMenuIndex: 3 // Проверить решения активно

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
            text: "Проверить решения"
            anchors {
                left: parent.left
                leftMargin: Theme.paddingLarge * scaleFactor
                verticalCenter: parent.verticalCenter
            }
            color: "white"
            font {
                family: "Montserrat"
                pixelSize: Theme.fontSizeLarge * 1.2
                weight: Font.Bold
            }
        }
    }

    Column {
        id: mainContainer
        anchors {
            top: header.bottom
            bottom: footer.top
            left: parent.left
            right: parent.right
            margins: Theme.paddingLarge * scaleFactor
        }
        spacing: Theme.paddingMedium * scaleFactor

        Rectangle {
            id: taskContainer1
            width: parent.width
            height: contentColumn1.implicitHeight + scaledSize(20)
            radius: scaledSize(32)
            color: secondaryColor
            anchors.horizontalCenter: parent.horizontalCenter

            Column {
                id: contentColumn1
                width: parent.width
                anchors.centerIn: parent
                spacing: Theme.paddingMedium * scaleFactor

                // Заголовок
                Item {
                    width: parent.width
                    height: Math.max(headerLabel1.implicitHeight, scaledSize(70))

                    Label {
                        id: headerLabel1
                        text: "Дискретная математика"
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

                // Список тем
                Column {
                    width: parent.width
                    spacing: Theme.paddingMedium * 1.4 * scaleFactor

                    Label {
                        text: "Темы:"
                        anchors.left: parent.left
                        anchors.leftMargin: Theme.paddingLarge * scaleFactor
                        topPadding: scaledSize(10)
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(26)
                            weight: Font.DemiBold
                        }
                    }

                    Label {
                        text: "Комбинаторика"
                        anchors.left: parent.left
                        anchors.leftMargin: Theme.paddingLarge * 2 * scaleFactor
                        bottomPadding: scaledSize(10)
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(22)
                            weight: Font.DemiBold
                            underline: true
                        }
                    }

                    // Отступ снизу
                    Item { width: 1; height: scaledSize(10) }
                }
            }
        }

        Label {
            text: "Группы:"
            anchors.left: parent.left
            anchors.leftMargin: Theme.paddingMedium * scaleFactor
            topPadding: scaledSize(30)
            color: primaryColor
            font {
                family: "Montserrat"
                pixelSize: scaledSize(28)
                weight: Font.DemiBold
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.12
            color: "white"

            Row {
                anchors {
                    left: parent.left
                    leftMargin: scaledSize(20)
                }
                spacing: Theme.paddingLarge * 1.2 * scaleFactor

                Column {
                    width: scaledSize(150)
                    height: scaledSize(160)
                    spacing: Theme.paddingSmall * scaleFactor

                    Image {
                        id: folderImage1
                        source: "../assets/papka.png"
                        width: scaledSize(140)
                        height: width
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Label {
                        text: "ФИТ-232"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(18)
                        }
                        anchors.top: folderImage1.bottom
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Клик1!")
                    }
                }

                Column {
                    width: scaledSize(150)
                    height: scaledSize(160)
                    spacing: Theme.paddingSmall * scaleFactor

                    Image {
                        id: folderImage2
                        source: "../assets/papka.png"
                        width: scaledSize(140)
                        height: width
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Label {
                        text: "ФИТ-231"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(18)
                        }
                        anchors.top: folderImage2.bottom
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Клик2!")
                    }
                }


                Column {
                    width: scaledSize(150)
                    height: scaledSize(160)
                    spacing: Theme.paddingSmall * scaleFactor

                    Image {
                        id: folderImage3
                        source: "../assets/papka.png"
                        width: scaledSize(140)
                        height: width
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Label {
                        text: "МО-231"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(18)
                        }
                        anchors.top: folderImage3.bottom
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Клик3!")
                    }
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.12
            color: "white"

            Row {
                anchors {
                    left: parent.left
                    leftMargin: scaledSize(20)
                }
                spacing: Theme.paddingLarge * 1.2 * scaleFactor

                Column {
                    width: scaledSize(150)
                    height: scaledSize(160)
                    spacing: Theme.paddingSmall * scaleFactor

                    Image {
                        id: folderImage4
                        source: "../assets/papka.png"
                        width: scaledSize(140)
                        height: width
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Label {
                        text: "ФИТ-233"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(18)
                        }
                        anchors.top: folderImage4.bottom
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Клик4!")
                    }
                }

                Column {
                    width: scaledSize(150)
                    height: scaledSize(160)
                    spacing: Theme.paddingSmall * scaleFactor

                    Image {
                        id: folderImage5
                        source: "../assets/papka.png"
                        width: scaledSize(140)
                        height: width
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Label {
                        text: "МО-232"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(18)
                        }
                        anchors.top: folderImage5.bottom
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: console.log("Клик5!")
                    }
                }
            }
        }
    }





    // Нижнее меню (точно такое же как в оригинале)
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
                    source: activeMenuIndex === 0 ? "../assets/upload_active.png" : "../assets/upload_inactive.png"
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
                        color: activeMenuIndex === 0 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "задания"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: activeMenuIndex === 0 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: activeMenuIndex = 0
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor

                Image {
                    source: activeMenuIndex === 1 ? "../assets/bank_active.png" : "../assets/bank_inactive.png"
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
                        color: activeMenuIndex === 1 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "заданий"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: activeMenuIndex === 1 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: activeMenuIndex = 1
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: -scaledSize(1.5)

                Image {
                    source: activeMenuIndex === 2 ? "../assets/room_active.png" : "../assets/room_inactive.png"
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
                        color: activeMenuIndex === 2 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "комната"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: activeMenuIndex === 2 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: activeMenuIndex = 2
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: scaledSize(7.5)

                Image {
                    source: activeMenuIndex === 3 ? "../assets/check_active.png" : "../assets/check_inactive.png"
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
                        color: activeMenuIndex === 3 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "решения"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: activeMenuIndex === 3 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: activeMenuIndex = 3
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 5
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: scaledSize(12.5)

                Image {
                    source: activeMenuIndex === 4 ? "../assets/profile_active.png" : "../assets/profile_inactive.png"
                    width: scaledSize(60)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Label {
                    text: "Профиль"
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter
                    color: activeMenuIndex === 4 ? activeColor : inactiveColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(14)
                    }
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: activeMenuIndex = 4
                }
            }
        }
    }
}
