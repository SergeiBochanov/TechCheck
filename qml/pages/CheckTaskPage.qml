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

        SilicaFlickable {
            id: flickable
            width: parent.width
            height: parent.height
            contentHeight: contentColumn.height
            clip: true

            VerticalScrollDecorator {}

            Column {
                id: contentColumn
                width: parent.width
                spacing: Theme.paddingLarge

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

                            Label {
                                text: "Множества"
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

                Rectangle {
                    id: taskContainer2
                    width: parent.width
                    height: contentColumn2.implicitHeight + scaledSize(20)
                    radius: scaledSize(32)
                    color: secondaryColor
                    anchors.horizontalCenter: parent.horizontalCenter

                    Column {
                        id: contentColumn2
                        width: parent.width
                        anchors.centerIn: parent
                        spacing: Theme.paddingMedium * scaleFactor

                        // Заголовок
                        Item {
                            width: parent.width
                            height: Math.max(headerLabel.implicitHeight, scaledSize(70))

                            Label {
                                id: headerLabel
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
                                text: "Вектор"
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

                            Label {
                                text: "Призма"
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

                Rectangle {
                    id: taskContainer3
                    width: parent.width
                    height: contentColumn3.implicitHeight + scaledSize(20)
                    radius: scaledSize(32)
                    color: secondaryColor
                    anchors.horizontalCenter: parent.horizontalCenter

                    Column {
                        id: contentColumn3
                        width: parent.width
                        anchors.centerIn: parent
                        spacing: Theme.paddingMedium * scaleFactor

                        // Заголовок
                        Item {
                            width: parent.width
                            height: Math.max(headerLabel3.implicitHeight, scaledSize(70))

                            Label {
                                id: headerLabel3
                                text: "Алгебра"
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
                                text: "Матрицы"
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

                Rectangle {
                    id: taskContainer4
                    width: parent.width
                    height: contentColumn4.implicitHeight + scaledSize(20)
                    radius: scaledSize(32)
                    color: secondaryColor
                    anchors.horizontalCenter: parent.horizontalCenter

                    Column {
                        id: contentColumn4
                        width: parent.width
                        anchors.centerIn: parent
                        spacing: Theme.paddingMedium * scaleFactor

                        // Заголовок
                        Item {
                            width: parent.width
                            height: Math.max(headerLabel4.implicitHeight, scaledSize(70))

                            Label {
                                id: headerLabel4
                                text: "Математический анализ"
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
                                text: "Производная"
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

                            Label {
                                text: "Дифференциал"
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

                            Label {
                                text: "Интеграл"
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
