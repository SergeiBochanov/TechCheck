import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: profilePage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color dividerColor: "#E0E0E0"
    property color warningColor: "#E72E50"
    property color confirmColor: "#00E64E"

    property int activeMenuIndex: 4 // Profile is active
    property bool showLogoutDialog: false

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    property string fullName: appSettings.userFio
    property string email: appSettings.userEmail

    property string lastName: fullName.split(" ")[0] || ""
    property string firstName: fullName.split(" ")[1] || ""
    property string middleName: fullName.split(" ")[2] || ""

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    Rectangle {
        anchors.fill: parent
        color: "white"
        z: -1
    }

    Column {
        id: mainColumn
        anchors.fill: parent
        spacing: 0

        Rectangle {
            id: header
            width: parent.width
            height: Screen.height * 0.09
            color: "#13335A"

            Label {
                text: "Профиль"
                anchors.centerIn: parent
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: Theme.fontSizeLarge * 1.2
                    weight: Font.Bold
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.08
            color: "white"

            Label {
                text: "Преподаватель"
                anchors.centerIn: parent
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                color: "#13335A"
                font {
                    family: "Montserrat"
                    pixelSize: Theme.fontSizeLarge * 1.1
                    weight: Font.Bold
                }
            }
        }

        Rectangle {
            width: parent.width * 0.95
            height: Screen.height * 0.3
            radius: height * 0.05
            color: "#DAECEC"
            anchors.horizontalCenter: parent.horizontalCenter

            Column {
                spacing: Theme.paddingLarge * 1.3
                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                    margins: Theme.paddingLarge
                }

                Column {
                    width: parent.width
                    spacing: Theme.paddingSmall * scaleFactor

                    Label {
                        text: "Фамилия"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }

                    Label {
                        text: lastName
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.DemiBold
                        }
                    }
                }

                Column {
                    width: parent.width
                    spacing: Theme.paddingSmall * scaleFactor

                    Label {
                        text: "Имя"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }
                    Label {
                        text: firstName
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.DemiBold
                        }
                    }
                }

                Column {
                    width: parent.width
                    spacing: Theme.paddingSmall * scaleFactor

                    Label {
                        text: "Отчество"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }

                    Label {
                        text: middleName
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.DemiBold
                        }
                    }
                }

                Column {
                    width: parent.width
                    spacing: Theme.paddingSmall * scaleFactor

                    Label {
                        text: "Почта"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }

                    Label {
                        text: email
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.DemiBold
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

        MouseArea {
            width: parent.width * 0.7
            height: scaledSize(93)
            anchors {
                left: parent.left
                bottom: parent.top
                bottomMargin: Theme.paddingSmall
            }

            Row {
                width: parent.width
                height: parent.height
                anchors.left: parent.left

                Image {
                    source: "../assets/get_out.png"
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width * 0.22
                    height: width
                }

                Label {
                    text: "Выйти из аккаунта"
                    color: "red"
                    anchors.verticalCenter: parent.verticalCenter
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.DemiBold
                    }
                }
            }

            onClicked: {
                showLogoutDialog = true
            }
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

    Rectangle {
        id: logoutDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: logoutColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showLogoutDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: logoutColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Вы действительно хотите выйти из аккаунта?"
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
                        onClicked: showLogoutDialog = false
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
                            mainColumn.children = []
                            footer.children = []
                            showLogoutDialog = false
                        }
                    }
                }
            }
        }
    }
}
