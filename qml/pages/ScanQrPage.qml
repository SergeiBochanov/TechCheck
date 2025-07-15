import QtQuick 2.0
import Sailfish.Silica 1.0
import QtMultimedia 5.6
import Amber.QrFilter 1.0
import org.nemomobile.notifications 1.0

Page {
    id: scanPage

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color dividerColor: "#E0E0E0"

    property int activeMenuIndex: 0

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    property var lastSentTimes: ({})

    Notification {
        id: toast
        isTransient: true
        appIcon: "icon-launcher"
    }

    function showToast(message) {
        toast.previewBody = message
        toast.publish()
    }

    QrFilter {
        id: qrFilter
        active: true
    }

    Connections {
        target: qrFilter

        onResultChanged: {
            if (qrFilter.result.length > 0) {
                console.log("QR найден:", qrFilter.result)

                var parts = qrFilter.result.split("-")

                if (parts.length === 2) {
                    var rowNumber = parseInt(parts[0])
                    var seatNumber = parseInt(parts[1])
                    var seatKey = rowNumber + "-" + seatNumber
                    var now = new Date()
                    var lastSentTime = scanPage.lastSentTimes[seatKey]

                    if (lastSentTime && (now - lastSentTime) < 10 * 60 * 1000) {
                        console.log("Не прошло 10 минут с последней отправки для этого места:", seatKey)
                        showToast("Вы отмечены!")
                        qrFilter.clearResult()
                        return
                    }

                    var dateTimeString = now.toISOString()

                    checkInQuery.checkInUser(dateTimeString, rowNumber, seatNumber)

                    scanPage.lastSentTimes[seatKey] = now
                    console.log("Отметка отправлена, время сохранено")
                } else {
                    console.error("Неверный формат QR-кода")
                    showToast("Неверный формат QR-кода. Ожидается 'ряд-место'")
                }

                qrFilter.clearResult()
            }
        }
    }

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
        spacing: 0

        Rectangle {
            id: header
            width: parent.width
            height: Screen.height * 0.1
            color: "white"

            Row {
                anchors {
                    fill: parent
                    topMargin: scaledSize(15)
                    bottomMargin: scaledSize(15)
                    leftMargin: scaledSize(15)
                    rightMargin: scaledSize(15)
                }
                spacing: scaledSize(100)

                MouseArea {
                    width: Theme.itemSizeLarge * 1.2
                    height: Theme.itemSizeLarge * 1.2
                    anchors.verticalCenter: parent.verticalCenter

                    Image {
                        source: "../assets/icon-s-list.png"
                        anchors.centerIn: parent
                        width: parent.width
                        height: width
                    }

                    onClicked: {
                        console.log("Кнопка списка нажата")
                    }
                }

                MouseArea {
                    width: parent.width * 0.4
                    height: parent.width * 0.1
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.horizontalCenter: parent.horizontalCenter

                    Image {
                        source: "../assets/miniTechCheck.svg"
                        width: parent.width
                        height: parent.height
                        anchors.horizontalCenter: parent.horizontalCenter
                        fillMode: Image.PreserveAspectFit
                    }
                }
            }
        }

        VideoOutput {
            id: videoOutput
            source: camera
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.8
            height: width * 1.1
            fillMode: VideoOutput.PreserveAspectCrop
            focus: visible
            filters: [qrFilter]
        }

        Camera {
            id: camera
            captureMode: Camera.CaptureVideo
            focus {
                focusMode: CameraFocus.FocusContinuous
                focusPointMode: CameraFocus.FocusPointAuto
            }

            imageCapture {
                onImageSaved: {
                    photoPath = "file:///" + path
                    camera.captureMode = Camera.CaptureVideo
                }
            }
        }

        Label {
            text: "Наведите камеру на QR-код"
            color: "#13335A"
            topPadding: scaledSize(20)
            font {
                family: "Montserrat"
                pixelSize: scaledSize(20)
            }
            anchors.horizontalCenter: parent.horizontalCenter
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
                    onClicked: activeMenuIndex = 0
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
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("StudentProfilePage.qml"))
                    }
                }
            }
        }
    }
}
