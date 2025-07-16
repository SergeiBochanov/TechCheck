import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: folderContentsPage

    property int folderId: -1
    property string folderName: ""
    property bool isLoading: true

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color warningColor: "#E72E50"
    property real scaleFactor: Math.min(width / 576, height / 1280)

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    ListModel {
        id: filesModel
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

    Flickable {
        id: flickable
        width: parent.width * 0.94
        height: parent.height - header.height - Theme.paddingLarge * scaleFactor
        contentWidth: width
        contentHeight: contentColumn.height
        anchors {
            top: header.bottom
            topMargin: Theme.paddingLarge * scaleFactor
            horizontalCenter: parent.horizontalCenter
        }
        clip: true
        visible: !isLoading

        Column {
            id: contentColumn
            width: parent.width
            spacing: Theme.paddingLarge * scaleFactor

            Label {
                text: folderName
                width: parent.width
                wrapMode: Text.Wrap
                color: primaryColor
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(28)
                    weight: Font.DemiBold
                }
                horizontalAlignment: Text.AlignLeft
            }

            Grid {
                width: parent.width
                columns: 3
                spacing: Theme.paddingMedium * scaleFactor

                Repeater {
                    model: filesModel

                    delegate: Column {
                        width: parent.width / 3 - Theme.paddingMedium * scaleFactor
                        spacing: (Theme.paddingSmall * scaleFactor) / 2

                        Image {
                            source: "../assets/pdf_icon.png"
                            width: scaledSize(141)
                            height: width
                            anchors.horizontalCenter: parent.horizontalCenter
                        }

                        Label {
                            text: model.name
                            width: parent.width
                            wrapMode: Text.Wrap
                            horizontalAlignment: Text.AlignHCenter
                            color: primaryColor
                            font {
                                family: "Montserrat"
                                pixelSize: scaledSize(18)
                                weight: Font.DemiBold
                            }
                        }

                        Image {
                            source: "../assets/trash_icon.png"
                            width: scaledSize(62)
                            height: width
                            anchors.horizontalCenter: parent.horizontalCenter

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    bankQuery.deleteFile(model.id);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    BusyIndicator {
        anchors.centerIn: parent
        running: isLoading
        size: BusyIndicatorSize.Large
        visible: isLoading
    }

    Connections {
        target: bankQuery
        onFolderContentsReceived: {
            filesModel.clear();
            if (Array.isArray(contents)) {
                for (var i = 0; i < contents.length; i++) {
                    filesModel.append({
                        id: contents[i].id,
                        name: contents[i].name,
                        path: contents[i].path
                    });
                }
            }
            isLoading = false;
        }

        onFileDeleted: {
            bankQuery.getFolderContents(folderId);
        }
    }

    Component.onCompleted: {
        bankQuery.getFolderContents(folderId);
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
                        text: "Загрузить \n задания"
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
                        text: "Банк \n заданий"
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
                        text: "Новая \n комната"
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
                        text: "Проверить \n решения"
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
