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
    property string group: appSettings.userGroup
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
            color: primaryColor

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
            id: studentTitle
            width: parent.width
            height: Screen.height * 0.08
            color: "white"

            Label {
                id: studentLabel
                text: "Студент"
                anchors.centerIn: parent
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                color: primaryColor
                font {
                    family: "Montserrat"
                    pixelSize: Theme.fontSizeLarge * 1.1
                    weight: Font.Bold
                }
            }
        }

        Rectangle {
            id: profileInfo
            width: parent.width * 0.95
            height: Screen.height * 0.37
            radius: height * 0.05
            color: secondaryColor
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
                        id: lastNameLabel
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
                        id: firstNameLabel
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
                        id: middleNameLabel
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
                        text: "Группа"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }

                    Label {
                        id: groupLabel
                        text: group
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
                        id: emailLabel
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
                topMargin: scaledSize(15)
                bottomMargin: scaledSize(48)
                leftMargin: scaledSize(80)
                rightMargin: scaledSize(80)
                horizontalCenter: parent.horizontalCenter
            }
            spacing: scaledSize(120)

            Column {
                width: (parent.width - scaledSize(64)*4) / 3
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor

                Image {
                    source: activeMenuIndex === 0 ? "../assets/checkin_active.png" : "../assets/checkin_inactive.png"
                    width: scaledSize(70)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

                    Label {
                        text: "Отметиться"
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
                        pageStack.push(Qt.resolvedUrl("ScanQrPage.qml"))
                    }
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 3
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor

                Image {
                    source: activeMenuIndex === 1 ? "../assets/getask_active.png" : "../assets/getask_inactive.png"
                    width: scaledSize(70)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

                    Label {
                        text: "Получить"
                        width: parent.width
                        horizontalAlignment: Text.AlignHCenter
                        color: activeMenuIndex === 1 ? activeColor : inactiveColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(14)
                        }
                    }

                    Label {
                        text: "задание"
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
                        pageStack.push(Qt.resolvedUrl("GetTasksPage.qml"))
                    }
                }
            }

            Column {
                width: (parent.width - scaledSize(64)*4) / 3
                height: parent.height
                spacing: Theme.paddingSmall * scaleFactor

                Image {
                    source: activeMenuIndex === 4 ? "../assets/profile_active.png" : "../assets/profile_inactive.png"
                    width: scaledSize(70)
                    height: width
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Column {
                    width: parent.width
                    spacing: 0
                    anchors.horizontalCenter: parent.horizontalCenter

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
                spacing: Theme.paddingLarge *2* scaleFactor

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
                            mainColumn.children=[]
                            showLogoutDialog = false
                            footer.children=[]
                        }
                    }
                }
            }
        }
    }
}
