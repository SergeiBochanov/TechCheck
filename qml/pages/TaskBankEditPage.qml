import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: bankPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color lightBlueColor: "#AAC0C0"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color dividerColor: "#E0E0E0"
    property color warningColor: "#E72E50"
    property color confirmColor: "#00E64E"

    property int activeMenuIndex: 1
    property string selectedSubject: ""
    property string selectedTopic: "КР 02.02.2025"
    property bool hasTopicTitle: true
    property bool showDeleteFolderDialog: false
    property bool showDeleteFileDialog: false
    property bool showSubjectError: false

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

    Column {
        id: mainContent
        width: parent.width * 0.94
        anchors {
            top: header.bottom
            topMargin: Theme.paddingLarge * scaleFactor
            horizontalCenter: parent.horizontalCenter
            bottom: footer.top
            bottomMargin: scaledSize(180)
        }
        spacing: Theme.paddingLarge * scaleFactor

        Column {
            width: parent.width
            spacing: 0

            Rectangle {
                id: subjectContainer
                width: parent.width
                height: selectedSubject === "" ? scaledSize(88) : scaledSize(120)
                radius: scaledSize(20)
                color: secondaryColor

                Column {
                    width: parent.width - Theme.paddingLarge * 2 * scaleFactor
                    anchors.verticalCenter: parent.verticalCenter
                    x: Theme.paddingLarge * scaleFactor
                    spacing: Theme.paddingSmall * scaleFactor

                    Label {
                        visible: selectedSubject !== ""
                        text: "Название предмета"
                        width: parent.width
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium * scaleFactor

                        Label {
                            id: subjectLabel
                            width: parent.width - scaledSize(80)
                            text: selectedSubject === "" ? "Выберите предмет" : selectedSubject
                            color: selectedSubject === "" ? textColor : primaryColor
                            font {
                                family: "Montserrat"
                                pixelSize: scaledSize(28)
                                weight: Font.Medium
                            }
                            elide: Text.ElideRight
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Image {
                            source: "../assets/dropdown.png"
                            width: scaledSize(70)
                            height: width
                            rotation: 90
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        subjectMenu.visible = !subjectMenu.visible
                        showSubjectError = false
                    }
                }
            }

            Item {
                width: parent.width
                height: scaledSize(10)
            }

            Label {
                text: "Поле обязательное для заполнения"
                color: warningColor
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(20)
                }
                leftPadding: Theme.paddingLarge * scaleFactor
                visible: showSubjectError && selectedSubject === ""
            }

            Rectangle {
                id: subjectMenu
                width: subjectContainer.width
                height: visible ? Math.min(subjectList.contentHeight + Theme.paddingMedium * 2 * scaleFactor, scaledSize(300)) : 0
                radius: scaledSize(20)
                color: "white"
                border.color: primaryColor
                border.width: 2
                visible: false
                anchors.left: subjectContainer.left

                Behavior on height { NumberAnimation { duration: 200 } }

                ListView {
                    id: subjectList
                    anchors {
                        fill: parent
                        margins: Theme.paddingMedium * scaleFactor
                    }
                    clip: true
                    model: ["Дискретная математика", "Алгебра", "Геометрия", "Оптимизация", "Машинное обучение", "Базы данных"]

                    delegate: Rectangle {
                        width: subjectMenu.width - Theme.paddingMedium * 2 * scaleFactor
                        height: scaledSize(60)
                        color: "transparent"

                        Label {
                            text: modelData
                            color: primaryColor
                            font {
                                family: "Montserrat"
                                pixelSize: scaledSize(24)
                            }
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                selectedSubject = modelData
                                subjectMenu.visible = false
                                showSubjectError = false
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            id: topicContainer
            width: parent.width
            height: scaledSize(340)
            radius: scaledSize(32)
            color: secondaryColor

            Column {
                width: parent.width
                height: parent.height
                spacing: 0

                Item {
                    width: parent.width
                    height: scaledSize(80)
                    anchors.topMargin: scaledSize(0)

                    Column {
                        anchors {
                            left: parent.left
                            leftMargin: Theme.paddingLarge * scaleFactor
                            verticalCenter: parent.verticalCenter
                        }
                        spacing: Theme.paddingSmall * scaleFactor

                        Label {
                            visible: hasTopicTitle
                            text: "Название темы"
                            color: textColor
                            font {
                                family: "Montserrat"
                                pixelSize: scaledSize(20)
                            }
                        }

                        TextInput {
                            id: topicInput
                            text: selectedTopic
                            color: primaryColor
                            font {
                                family: "Montserrat"
                                pixelSize: scaledSize(28)
                                weight: Font.Medium
                            }
                            selectByMouse: true
                        }
                    }

                    Image {
                        source: "../assets/trash_icon.png"
                        width: scaledSize(62)
                        height: width
                        anchors {
                            right: parent.right
                            rightMargin: Theme.paddingLarge * scaleFactor
                            verticalCenter: parent.verticalCenter
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: showDeleteFolderDialog = true
                        }
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            right: parent.right
                            bottom: parent.bottom
                        }
                        height: scaledSize(4)
                        color: lightBlueColor
                    }
                }

                Item {
                    width: parent.width
                    height: parent.height - scaledSize(80)
                    anchors.bottomMargin: Theme.paddingLarge * scaleFactor

                    Row {
                        width: parent.width
                        height: parent.height
                        spacing: 0

                        Column {
                            id: taskColumn
                            width: parent.width / 3
                            height: parent.height
                            spacing: 0

                            Item {
                                width: parent.width
                                height: scaledSize(15)
                            }

                            Rectangle {
                                id: taskRect
                                width: scaledSize(141)
                                height: scaledSize(185)
                                anchors.horizontalCenter: parent.horizontalCenter
                                border {
                                    width: scaledSize(2)
                                    color: primaryColor
                                }
                                color: "transparent"

                                Image {
                                    source: "../assets/task.png"
                                    anchors.fill: parent
                                    fillMode: Image.PreserveAspectFit
                                }
                            }

                            Rectangle {
                                width: scaledSize(141)
                                height: scaledSize(28)
                                anchors.horizontalCenter: parent.horizontalCenter
                                color: primaryColor

                                Label {
                                    id: fileNameLabel
                                    text: "вариант_1.pdf"
                                    anchors {
                                        left: parent.left
                                        leftMargin: Theme.paddingSmall * scaleFactor
                                        verticalCenter: parent.verticalCenter
                                    }
                                    color: "white"
                                    font {
                                        family: "Montserrat"
                                        pixelSize: scaledSize(10)
                                    }
                                }

                                Image {
                                    source: "../assets/plus_icon_white.png"
                                    width: scaledSize(21)
                                    height: width
                                    anchors {
                                        right: parent.right
                                        rightMargin: Theme.paddingSmall * scaleFactor
                                        verticalCenter: parent.verticalCenter
                                    }
                                    rotation: 45

                                    MouseArea {
                                        anchors.fill: parent
                                        onClicked: showDeleteFileDialog = true
                                    }
                                }
                            }
                        }

                        Item {
                            width: parent.width / 3
                            height: parent.height
                        }

                        Item {
                            width: parent.width / 3
                            height: parent.height
                        }
                    }
                }
            }
        }
    }

    Item {
        width: parent.width
        height: scaledSize(180)
        anchors {
            bottom: footer.top
            bottomMargin: Theme.paddingLarge * scaleFactor
            horizontalCenter: parent.horizontalCenter
        }

        Rectangle {
            id: addButton
            width: scaledSize(100)
            height: width
            radius: scaledSize(24)
            color: primaryColor
            anchors {
                right: saveButton.right
                bottom: saveButton.top
                bottomMargin: Theme.paddingMedium * scaleFactor
            }

            Image {
                source: "../assets/plus_icon_white.png"
                width: scaledSize(80)
                height: width
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                }
            }
        }

        Rectangle {
            id: saveButton
            width: parent.width * 0.94
            height: scaledSize(100)
            radius: scaledSize(24)
            color: primaryColor
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter

            Label {
                text: "Сохранить"
                anchors.centerIn: parent
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(28)
                    weight: Font.Bold
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    if (selectedSubject === "") {
                        showSubjectError = true
                    } else {
                        showSubjectError = false
                        console.log("Данные сохранены")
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
                    onClicked: pageStack.push(Qt.resolvedUrl("UploadTasksPage.qml"))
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

    Rectangle {
        id: deleteFolderDialog
        width: scaledSize(450)
        height: dialogContentFolder.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showDeleteFolderDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: dialogContentFolder
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Удалить папку \"" + topicInput.text + "\"?"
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
                spacing: Theme.paddingLarge * scaleFactor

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
                        onClicked: showDeleteFolderDialog = false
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
                            topicContainer.destroy()
                            showDeleteFolderDialog = false
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: deleteFileDialog
        width: scaledSize(450)
        height: dialogContentFile.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showDeleteFileDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: dialogContentFile
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Удалить файл \"" + fileNameLabel.text + "\"?"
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
                spacing: Theme.paddingLarge * scaleFactor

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
                        onClicked: showDeleteFileDialog = false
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
                            taskRect.parent.destroy()
                            showDeleteFileDialog = false
                        }
                    }
                }
            }
        }
    }
}
