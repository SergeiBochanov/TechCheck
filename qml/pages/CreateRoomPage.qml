import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: createRoomPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color warningColor: "#E72E50"
    property color confirmColor: "#00E64E"

    property string selectedSubject: ""
    property string topicName: ""
    property string roomCode: ""
    property string workTime: ""
    property int activeMenuIndex: 2
    property bool showTimeError: false
    property bool showSubjectError: false
    property bool showTopicError: false
    property bool showConfirmationDialog: false
    property string createdRoomCode: ""

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    function validateAndComplete() {
        showSubjectError = selectedSubject === ""
        showTopicError = topicName === ""

        if (!showSubjectError && !showTopicError) {
            console.log("Данные корректны, показываем диалог подтверждения");
            showConfirmationDialog = true
        } else {
            console.log("Ошибка валидации: заполните все поля");
        }
    }

    ListModel {
        id: subjectsModel
    }

    ListModel {
        id: foldersModel
    }

    Component.onCompleted: {
        if (!bankQuery || !roomQuery || !listsQuery) {
            console.error("Ошибка: Один из объектов bankQuery, roomQuery или listsQuery не определен!");
            return;
        }

        roomQuery.roomCreated.connect(function(code) {
            createdRoomCode = code;
            roomCode = code;
        });

        roomQuery.roomCreationFailed.connect(function(error) {
            console.log("Ошибка создания комнаты:", error);
        });

        bankQuery.subjectFoldersReceived.connect(function(folders) {
            foldersModel.clear();
            for (var i = 0; i < folders.length; i++) {
                var folder = folders[i];
                foldersModel.append({"name": folder.name, "id": folder.id});
            }
        });

        listsQuery.subjectsListReceived.connect(function(subjects) {
            subjectsModel.clear();
            for (var i = 0; i < subjects.length; i++) {
                subjectsModel.append({"name": subjects[i]});
            }
        });

        listsQuery.fetchSubjectsList();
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
            text: "Создать комнату"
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
            left: parent.left
            leftMargin: Theme.paddingLarge * scaleFactor
            bottom: footer.top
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
                    model: subjectsModel

                    delegate: Rectangle {
                        width: subjectMenu.width - Theme.paddingMedium * 2 * scaleFactor
                        height: scaledSize(60)
                        color: "transparent"

                        Label {
                            text: name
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
                                selectedSubject = name
                                subjectMenu.visible = false
                                showSubjectError = false
                                // Запрашиваем папки для выбранного предмета
                                bankQuery.getSubjectFolders(appSettings.userId, selectedSubject)
                            }
                        }
                    }
                }
            }
        }

        Column {
            width: parent.width
            spacing: 0

            Rectangle {
                id: topicContainer
                width: parent.width
                height: topicName === "" ? scaledSize(88) : scaledSize(120)
                radius: scaledSize(20)
                color: secondaryColor

                Column {
                    width: parent.width - Theme.paddingLarge * 2 * scaleFactor
                    anchors.verticalCenter: parent.verticalCenter
                    x: Theme.paddingLarge * scaleFactor
                    spacing: Theme.paddingSmall * scaleFactor
                    Label {
                        visible: topicName !== ""
                        text: "Название темы"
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
                            id: topicLabel
                            width: parent.width - scaledSize(80)
                            text: topicName === "" ? "Выберите тему" : topicName
                            color: topicName === "" ? textColor : primaryColor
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
                        topicMenu.visible = !topicMenu.visible
                        showTopicError = false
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
                visible: showTopicError && topicName === ""
            }

            Rectangle {
                id: topicMenu
                width: topicContainer.width
                height: visible ? Math.min(topicList.contentHeight + Theme.paddingMedium * 2 * scaleFactor, scaledSize(300)) : 0
                radius: scaledSize(20)
                color: "white"
                border.color: primaryColor
                border.width: 2
                visible: false
                anchors.left: topicContainer.left

                Behavior on height { NumberAnimation { duration: 200 } }

                ListView {
                    id: topicList
                    anchors {
                        fill: parent
                        margins: Theme.paddingMedium * scaleFactor
                    }
                    clip: true
                    model: foldersModel

                    delegate: Rectangle {
                        width: topicMenu.width - Theme.paddingMedium * 2 * scaleFactor
                        height: scaledSize(60)
                        color: "transparent"

                        Label {
                            text: name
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
                                topicName = name
                                topicMenu.visible = false
                                showTopicError = false
                            }
                        }
                    }
                }
            }
        }

        Column {
            width: parent.width
            spacing: 0

            Rectangle {
                id: timeContainer
                width: parent.width
                height: workTime === "" ? scaledSize(88) : scaledSize(120)
                radius: scaledSize(20)
                color: secondaryColor

                Column {
                    width: parent.width - Theme.paddingLarge * 2 * scaleFactor
                    anchors.verticalCenter: parent.verticalCenter
                    x: Theme.paddingLarge * scaleFactor
                    spacing: Theme.paddingSmall * scaleFactor

                    Label {
                        visible: workTime !== ""
                        text: "Время на работу (мин.)"
                        width: parent.width
                        color: textColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(20)
                        }
                    }

                    TextInput {
                        id: timeInput
                        width: parent.width
                        height: scaledSize(40)
                        text: workTime
                        color: workTime === "" ? textColor : primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.Medium
                        }
                        inputMethodHints: Qt.ImhDigitsOnly
                        validator: IntValidator { bottom: 1; top: 1000 }

                        onTextChanged: {
                            workTime = text
                            if (text === "") {
                                timePlaceholder.text = "Укажите время на работу (мин.)"
                            } else {
                                timePlaceholder.text = ""
                                showTimeError = false
                            }
                        }

                        Text {
                            id: timePlaceholder
                            text: "Укажите время на работу (мин.)"
                            color: textColor
                            visible: timeInput.text === ""
                            font: timeInput.font
                        }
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
                visible: showTimeError && workTime === ""
            }
        }

        Item {
            width: parent.width
            height: scaledSize(40)
        }

        Column {
            width: parent.width
            spacing: scaledSize(15)

            Label {
                text: "Ваш код:"
                color: primaryColor
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(28)
                    weight: Font.Bold
                }
            }

            Rectangle {
                id: codeFrame
                width: parent.width
                height: scaledSize(125)
                radius: scaledSize(20)
                border.color: primaryColor
                border.width: 4
                color: "transparent"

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
            }
        }
    }

    Rectangle {
        id: closeRoomButton
        width: parent.width * 0.94
        height: scaledSize(93)
        radius: scaledSize(24)
        color: createdRoomCode !== "" ? primaryColor : inactiveColor
        anchors {
            horizontalCenter: parent.horizontalCenter
            bottom: footer.top
            bottomMargin: scaledSize(135) // отступ над первой кнопкой
        }

        Label {
            text: "Закрыть комнату и скачать решения"
            anchors.centerIn: parent
            color: "white"
            opacity: createdRoomCode !== "" ? 1.0 : 0.5
            font {
                family: "Montserrat"
                pixelSize: scaledSize(28)
                weight: Font.Bold
            }
        }

        MouseArea {
            anchors.fill: parent
            enabled: createdRoomCode !== ""
            onClicked: {
                console.log("Закрываем комнату и скачиваем PDF...");
                // TODO: Вызови здесь метод для завершения комнаты и скачивания PDF
                // Например: roomQuery.closeRoomAndDownload(createdRoomCode)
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
                text: "Создать комнату"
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
                onClicked: {
                    console.log("Нажата кнопка 'Завершить'");
                    validateAndComplete();
                }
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

    Rectangle {
        id: confirmationDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: confirmationColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showConfirmationDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: confirmationColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Создать комнату?"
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
                        onClicked: showConfirmationDialog = false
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
                            console.log("Подтверждено создание комнаты");
                            roomQuery.createRoom(selectedSubject, topicName,
                                               parseInt(workTime), "",
                                               appSettings.userId);
                            showConfirmationDialog = false;
                        }
                    }
                }
            }
        }
    }
}
