import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: getTaskPage

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color confirmColor: "#E72E50"

    property string roomCode: ""
    property int activeMenuIndex: 1
    property string errorMessage: ""

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    function joinRoom() {
        if (roomCode.length < 6) {
            errorMessage = "Не менее 6 символов"
            return
        }

        var userId = appSettings.userId
        if (!userId || userId <= 0) {
            errorMessage = "Ошибка: пользователь не авторизован"
            return
        }

        errorMessage = ""
        console.log("Попытка присоединиться к комнате с кодом:", roomCode)
        roomJoinQuery.joinRoom(roomCode, userId)
    }

    function isValidChar(c) {
        return /^[a-zA-Z0-9]$/.test(c)
    }

    Component.onCompleted: {
        roomJoinQuery.roomJoinSuccess.connect(function(fileUrl) {
            console.log("Успешное подключение к комнате. URL файла:", fileUrl)
            var savePath = StandardPaths.documents + "/assignment_" + Date.now() + ".pdf"
            fileDownloader.downloadFile(fileUrl, savePath)
        })

        roomJoinQuery.roomJoinFailed.connect(function(error) {
            errorMessage = error
            console.log("Ошибка подключения к комнате:", error)
        })

        fileDownloader.fileDownloaded.connect(function(localPath) {
            console.log("Файл успешно загружен:", localPath)
            pageStack.push(Qt.resolvedUrl("AssignmentViewPage.qml"), {
                documentPath: "file://" + localPath
            })
        })

        fileDownloader.downloadFailed.connect(function(error) {
            errorMessage = "Ошибка загрузки файла: " + error
            console.log("Ошибка загрузки файла:", error)
        })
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
            text: "Получить задание"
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
            bottom: footer.top
            horizontalCenter: parent.horizontalCenter
        }
        spacing: 0

        Item {
            width: parent.width
            height: parent.height * 0.3
        }

        Label {
            width: parent.width
            text: "Введите код, чтобы присоединиться к комнате преподавателя"
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap
            maximumLineCount: 3
            color: primaryColor
            font {
                family: "Montserrat"
                pixelSize: scaledSize(32)
                weight: Font.Bold
            }
            anchors.horizontalCenter: parent.horizontalCenter
            leftPadding: Theme.paddingLarge * scaleFactor
            rightPadding: Theme.paddingLarge * scaleFactor
        }

        Item {
            width: parent.width
            height: scaledSize(25)
        }

        Rectangle {
            id: codeFrame
            width: parent.width
            height: scaledSize(125)
            radius: scaledSize(20)
            border.color: primaryColor
            border.width: 4
            color: "transparent"
            anchors.horizontalCenter: parent.horizontalCenter

            MouseArea {
                anchors.fill: parent
                onClicked: codeInput.forceActiveFocus()
            }

            Item {
                anchors.centerIn: parent
                width: parent.width - Theme.paddingLarge * 2 * scaleFactor
                height: scaledSize(80)

                Row {
                    anchors.centerIn: parent
                    spacing: scaledSize(10)

                    Repeater {
                        model: 6
                        delegate: Column {
                            spacing: scaledSize(5)
                            width: scaledSize(40)

                            Label {
                                width: parent.width
                                height: scaledSize(64)
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                text: roomCode.length > index ? roomCode.charAt(index) : "✕"
                                color: primaryColor
                                font {
                                    family: "Montserrat"
                                    pixelSize: scaledSize(64)
                                    weight: Font.Bold
                                }
                            }

                            Rectangle {
                                width: scaledSize(20)
                                height: scaledSize(4)
                                color: roomCode.length > index ? primaryColor : "transparent"
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                    }
                }

                TextInput {
                    id: codeInput
                    anchors.fill: parent
                    color: "transparent"
                    font.pixelSize: 1
                    maximumLength: 6
                    validator: RegExpValidator { regExp: /[a-zA-Z0-9]{0,6}/ }
                    inputMethodHints: Qt.ImhNoPredictiveText
                    onTextChanged: {
                        var filtered = ""
                        for (var i = 0; i < text.length; i++) {
                            if (isValidChar(text.charAt(i))) {
                                filtered += text.charAt(i)
                            }
                        }
                        if (filtered !== text) {
                            text = filtered
                            return
                        }
                        roomCode = text
                        errorMessage = ""
                    }
                }
            }
        }

        Item {
            width: parent.width
            height: scaledSize(15)
        }

        Label {
            text: errorMessage
            anchors.left: parent.left
            anchors.leftMargin: 0
            color: confirmColor
            visible: errorMessage !== ""
            font {
                family: "Montserrat"
                pixelSize: scaledSize(20)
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

        Rectangle {
            width: parent.width * 0.94
            height: scaledSize(93)
            radius: scaledSize(24)
            color: primaryColor
            anchors {
                horizontalCenter: parent.horizontalCenter
                bottom: parent.top
                bottomMargin: Theme.paddingLarge * scaleFactor
            }

            Label {
                text: "Присоединиться"
                anchors.centerIn: parent
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(32)
                    weight: Font.Bold
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: joinRoom()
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
                    onClicked: activeMenuIndex = 1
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
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("StudentProfilePage.qml"))
                    }
                }
            }
        }
    }
}
