import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: registerPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color backgroundColor: "white"
    property color formBackgroundColor: "#F8FEFC"
    property color textColor: primaryColor
    property color placeholderColor: "#888888"
    property color buttonColor: primaryColor
    property color buttonTextColor: "white"
    property color checkboxBorderColor: primaryColor

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    Component.onCompleted: {
        accountQuery.registerSuccess.connect(function(role) {
            if (role === "student") {
                pageStack.push(Qt.resolvedUrl("SearchGroupPage.qml"))
            } else if (role === "teacher") {
                pageStack.push(Qt.resolvedUrl("TeacherProfilePage.qml"))
            }
        })
    }

    Rectangle {
        anchors.fill: parent
        color: backgroundColor
    }

    Rectangle {
        id: formContainer
        width: parent.width * 0.9
        height: implicitHeight + scaledSize(40)
        anchors.centerIn: parent
        color: formBackgroundColor
        radius: scaledSize(24)

        Column {
            id: mainColumn
            width: parent.width * 0.9
            spacing: scaledSize(20)
            anchors.centerIn: parent

            Image {
                id: logo
                source: "../assets/miniTechCheck.svg"
                width: parent.width * 0.9
                height: scaledSize(100)
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
            }

            Row {
                width: parent.width
                spacing: scaledSize(30)

                Rectangle {
                    width: parent.width * 0.45
                    height: scaledSize(75)
                    radius: height * 0.32
                    color: backgroundColor

                    Label {
                        text: "Вход"
                        anchors.centerIn: parent
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(30)
                            weight: Font.Medium
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: pageStack.push(Qt.resolvedUrl("LoginFormPage.qml"), PageStackAction.Immediate)
                    }
                }

                Rectangle {
                    width: parent.width * 0.475
                    height: scaledSize(75)
                    radius: height * 0.24
                    color: buttonColor

                    Label {
                        text: "Регистрация"
                        anchors.centerIn: parent
                        color: buttonTextColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(30)
                            weight: Font.Medium
                        }
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: scaledSize(75)
                color: secondaryColor
                radius: height * 0.24

                TextInput {
                    id: lastNameInput
                    anchors {
                        fill: parent
                        margins: scaledSize(15)
                    }
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                    }
                    color: textColor
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    text: "Фамилия"
                    visible: !lastNameInput.text
                    anchors {
                        left: parent.left
                        leftMargin: scaledSize(15)
                        verticalCenter: parent.verticalCenter
                    }
                    color: placeholderColor
                    font: lastNameInput.font
                }
            }

            Rectangle {
                width: parent.width
                height: scaledSize(75)
                color: secondaryColor
                radius: height * 0.24

                TextInput {
                    id: firstNameInput
                    anchors {
                        fill: parent
                        margins: scaledSize(15)
                    }
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                    }
                    color: textColor
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    text: "Имя"
                    visible: !firstNameInput.text
                    anchors {
                        left: parent.left
                        leftMargin: scaledSize(15)
                        verticalCenter: parent.verticalCenter
                    }
                    color: placeholderColor
                    font: firstNameInput.font
                }
            }

            Rectangle {
                width: parent.width
                height: scaledSize(75)
                color: secondaryColor
                radius: height * 0.24

                TextInput {
                    id: middleNameInput
                    anchors {
                        fill: parent
                        margins: scaledSize(15)
                    }
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                    }
                    color: textColor
                    verticalAlignment: Text.AlignVCenter
                }

                Text {
                    text: "Отчество"
                    visible: !middleNameInput.text
                    anchors {
                        left: parent.left
                        leftMargin: scaledSize(15)
                        verticalCenter: parent.verticalCenter
                    }
                    color: placeholderColor
                    font: middleNameInput.font
                }
            }

            Column {
                width: parent.width
                spacing: scaledSize(10)

                Label {
                    text: "Я:"
                    color: textColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                    }
                }

                Row {
                    spacing: scaledSize(10)
                    height: scaledSize(60)

                    Rectangle {
                        id: studentCheckbox
                        width: scaledSize(30)
                        height: width
                        radius: scaledSize(4)
                        color: "transparent"
                        border.color: checkboxBorderColor
                        border.width: scaledSize(3)
                        anchors.verticalCenter: parent.verticalCenter

                        property bool checked: false

                        Image {
                            id: studentTick
                            anchors.centerIn: parent
                            source: "../assets/check_icon.png"
                            width: scaledSize(25)
                            height: width
                            visible: false
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (!studentCheckbox.checked) {
                                    studentCheckbox.checked = true
                                    teacherCheckbox.checked = false
                                }
                            }
                        }
                    }

                    Label {
                        text: "Студент"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(32)
                        }
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                Row {
                    spacing: scaledSize(10)
                    height: scaledSize(60)

                    Rectangle {
                        id: teacherCheckbox
                        width: scaledSize(30)
                        height: width
                        radius: scaledSize(4)
                        color: "transparent"
                        border.color: checkboxBorderColor
                        border.width: scaledSize(3)
                        anchors.verticalCenter: parent.verticalCenter

                        property bool checked: false

                        Image {
                            id: teacherTick
                            anchors.centerIn: parent
                            source: "../assets/check_icon.png"
                            visible: false
                            width: scaledSize(25)
                            height: width
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                if (!teacherCheckbox.checked) {
                                    teacherCheckbox.checked = true
                                    studentCheckbox.checked = false
                                }
                            }
                        }
                    }

                    Label {
                        text: "Преподаватель"
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(32)
                        }
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: scaledSize(75)
                color: secondaryColor
                radius: height * 0.24

                TextInput {
                    id: emailInput
                    anchors {
                        fill: parent
                        margins: scaledSize(15)
                    }
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                    }
                    color: textColor
                    verticalAlignment: Text.AlignVCenter
                    inputMethodHints: Qt.ImhEmailCharactersOnly
                }

                Text {
                    text: "E-mail"
                    visible: !emailInput.text
                    anchors {
                        left: parent.left
                        leftMargin: scaledSize(15)
                        verticalCenter: parent.verticalCenter
                    }
                    color: placeholderColor
                    font: emailInput.font
                }
            }

            Rectangle {
                width: parent.width
                height: scaledSize(75)
                color: secondaryColor
                radius: height * 0.24

                TextInput {
                    id: passwordInput
                    anchors {
                        fill: parent
                        margins: scaledSize(15)
                    }
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                    }
                    color: textColor
                    verticalAlignment: Text.AlignVCenter
                    echoMode: TextInput.Password
                }

                Text {
                    text: "Пароль"
                    visible: !passwordInput.text
                    anchors {
                        left: parent.left
                        leftMargin: scaledSize(15)
                        verticalCenter: parent.verticalCenter
                    }
                    color: placeholderColor
                    font: passwordInput.font
                }
            }

            Item {
                width: parent.width
                height: scaledSize(40)
            }

            Rectangle {
                width: parent.width
                height: scaledSize(100)
                radius: height * 0.24
                color: buttonColor

                Label {
                    text: "Зарегистрироваться"
                    anchors.centerIn: parent
                    color: buttonTextColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(32)
                        weight: Font.Bold
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (lastNameInput.text.length != 0 && firstNameInput.text.length != 0 &&
                            middleNameInput.text.length != 0 && emailInput.text.length != 0 &&
                            passwordInput.text.length != 0)
                        {
                            var fio = lastNameInput.text + " " + firstNameInput.text + " " + middleNameInput.text

                            var role = ""
                            if (studentCheckbox.checked) role = "student"
                            else if (teacherCheckbox.checked) role = "teacher"

                            if (role != "") accountQuery.registerUser(fio, emailInput.text, passwordInput.text, role)
                        }
                    }
                }
            }
        }
    }

    Connections {
        target: studentCheckbox
        onCheckedChanged: {
            studentTick.visible = studentCheckbox.checked
            if (studentCheckbox.checked && teacherCheckbox.checked) {
                teacherCheckbox.checked = false
            }
        }
    }

    Connections {
        target: teacherCheckbox
        onCheckedChanged: {
            teacherTick.visible = teacherCheckbox.checked
            if (teacherCheckbox.checked && studentCheckbox.checked) {
                studentCheckbox.checked = false
            }
        }
    }
}
