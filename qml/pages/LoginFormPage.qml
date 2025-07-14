import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: loginPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color backgroundColor: "white"
    property color formBackgroundColor: "#F8FEFC"
    property color textColor: primaryColor
    property color buttonTextColor: "white"
    property color placeholderColor: "#888888"
    property color linkColor: primaryColor

    property real scaleFactor: Math.min(width / 576, height / 1024)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    Component.onCompleted: {
        accountQuery.loginSuccess.connect(function(role) {
            if (role === "student") {
                pageStack.push(Qt.resolvedUrl("StudentProfilePage.qml"))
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
        height: implicitHeight + scaledSize(100)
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
                    radius: height * 0.24
                    color: primaryColor

                    Label {
                        text: "Вход"
                        anchors.centerIn: parent
                        color: buttonTextColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(32)
                            weight: Font.Medium
                        }
                    }
                }

                Rectangle {
                    width: parent.width * 0.45
                    height: scaledSize(75)
                    radius: height * 0.32
                    color: backgroundColor

                    Label {
                        text: "Регистрация"
                        anchors.centerIn: parent
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(32)
                            weight: Font.Medium
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: pageStack.push(Qt.resolvedUrl("RegisterFormPage.qml"), PageStackAction.Immediate)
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

            Label {
                text: "Забыли пароль?"
                width: parent.width
                horizontalAlignment: Text.AlignRight
                color: linkColor
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(20)
                    weight: Font.Medium
                }
            }

            Item {
                width: parent.width
                height: scaledSize(20)
            }

            Rectangle {
                width: parent.width
                height: scaledSize(85)
                radius: height * 0.24
                color: primaryColor

                Label {
                    text: "Войти"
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
                        if (emailInput.text.length != 0 && passwordInput.text.length != 0) {
                            accountQuery.loginUser(emailInput.text, passwordInput.text)
                        }
                    }
                }
            }
        }
    }
}
