import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: groupPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color borderColor: "#AAC0C0"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color cancelColor: "#E72E50"
    property color confirmColor: "#00E64E"

    property string searchText: ""
    property string selectedGroup: ""
    property bool showConfirmation: false
    property real scaleFactor: Math.min(width / 576, height / 1280)

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    ListModel {
        id: groupsModel
    }

    ListModel {
        id: filteredGroups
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
            text: "Укажите свою группу"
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
            bottom: parent.bottom
        }
        spacing: Theme.paddingLarge * scaleFactor

        Rectangle {
            id: searchBox
            width: parent.width
            height: scaledSize(93)
            radius: scaledSize(24)
            color: secondaryColor
            border.color: borderColor
            border.width: 4
            anchors.horizontalCenter: parent.horizontalCenter

            Row {
                anchors.fill: parent
                spacing: 0

                Item {
                    width: scaledSize(90)
                    height: parent.height

                    Image {
                        source: "../assets/search.png"
                        width: scaledSize(44)
                        height: width
                        anchors.centerIn: parent
                    }
                }

                Item {
                    width: parent.width - scaledSize(50)
                    height: parent.height

                    TextInput {
                        id: searchInput
                        anchors.fill: parent
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(32)
                        }
                        verticalAlignment: TextInput.AlignVCenter
                        onTextChanged: searchText = text

                        Text {
                            text: "Поиск"
                            color: primaryColor
                            font: searchInput.font
                            visible: searchInput.text === ""
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }
            }
        }

        Rectangle {
            id: groupsList
            width: parent.width
            height: filteredGroups.count > 0 ? scaledSize(80) * filteredGroups.count + border.width * 2 : 0
            radius: scaledSize(24)
            color: secondaryColor
            border.color: borderColor
            border.width: 4
            visible: filteredGroups.count > 0
            anchors.horizontalCenter: parent.horizontalCenter

            ListView {
                id: groupsListView
                anchors {
                    fill: parent
                    margins: border.width
                }
                clip: true
                model: filteredGroups
                interactive: false

                delegate: Item {
                    width: parent.width
                    height: scaledSize(80)

                    Label {
                        text: name
                        color: primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                        }
                        anchors {
                            left: parent.left
                            leftMargin: Theme.paddingLarge * scaleFactor
                            verticalCenter: parent.verticalCenter
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 2
                        color: borderColor
                        anchors.bottom: parent.bottom
                        visible: index < filteredGroups.count - 1
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            selectedGroup = name
                            showConfirmation = true
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: confirmationDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: confirmationColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showConfirmation
        anchors.centerIn: parent
        z: 1

        Column {
            id: confirmationColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Ваша группа " + selectedGroup
                width: parent.width
                wrapMode: Text.Wrap
                maximumLineCount: 2
                elide: Text.ElideRight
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
                    color: cancelColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.DemiBold
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            showConfirmation = false
                            selectedGroup = ""
                        }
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
                            accountQuery.setUserGroup(selectedGroup)
                            showConfirmation = false
                        }
                    }
                }
            }
        }
    }

    function updateFilteredGroups() {
        filteredGroups.clear()
        for (var i = 0; i < groupsModel.count; i++) {
            var group = groupsModel.get(i)
            if (searchText === "" || group.name.toLowerCase().indexOf(searchText.toLowerCase()) === 0) {
                filteredGroups.append(group)
            }
        }
    }

    onSearchTextChanged: updateFilteredGroups()

    Component.onCompleted: {
        listsQuery.fetchGroupsList()
    }

    Connections {
        target: listsQuery
        onGroupsListReceived: {
            groupsModel.clear()
            for (var i = 0; i < groups.length; ++i) {
                groupsModel.append({ "name": groups[i] })
            }
            updateFilteredGroups()
        }
    }

    Connections {
        target: accountQuery
        onGroupSetSuccess: {
            var role = appSettings.userRole
            if (role === "student") {
                pageStack.push(Qt.resolvedUrl("StudentProfilePage.qml"))
            } else if (role === "teacher") {
                pageStack.push(Qt.resolvedUrl("TeacherProfilePage.qml"))
            }
        }
    }
}
