import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1

Page {
    id: uploadPage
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
    property int activeMenuIndex: 0
    property bool showSubjectError: false
    property bool showTopicError: false
    property bool showConfirmationDialog: false
    property bool showDeleteFileDialog: false
    property bool showNoFilesError: false
    property bool isUploading: false

    ListModel {
        id: selectedFilesModel
    }

    property bool hasFiles: selectedFilesModel.count > 0

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    function validateAndUpload() {
        if (isUploading) return;

        showSubjectError = selectedSubject === ""
        showTopicError = topicName === ""

        if (!showSubjectError && !showTopicError) {
            if (hasFiles) {
                var filePaths = []
                for (var i = 0; i < selectedFilesModel.count; i++) {
                    filePaths.push(selectedFilesModel.get(i).filePath)
                }

                if (fileUploader) {
                    isUploading = true
                    fileUploader.subjectName = selectedSubject
                    fileUploader.uploadFiles(filePaths, topicName)
                    showConfirmationDialog = false
                } else {
                    console.warn("fileUploader не подключён")
                }
            } else {
                showNoFilesError = true
            }
        }
    }

    Component.onCompleted: {
        if (fileUploader) {
            fileUploader.uploadSuccess.connect(function() {
                console.log("Файлы успешно загружены")
                selectedFilesModel.clear()
                topicName = ""
                isUploading = false
            })

            fileUploader.uploadFailed.connect(function(error) {
                console.error("Ошибка загрузки файлов: " + error)
                isUploading = false
            })
        }
    }

    Component {
        id: fileDialogComponent

        Dialog {
            id: fileDialog

            property string currentFolder: "file://" + documentPath

            Column {
                width: parent.width
                spacing: Theme.paddingSmall

                DialogHeader {
                    title: "Выбор файла"
                }

                Label {
                    text: currentFolder
                    font.pixelSize: Theme.fontSizeExtraSmall
                    truncationMode: TruncationMode.Fade
                    width: parent.width
                    wrapMode: Text.NoWrap
                }

                FolderListModel {
                    id: folderModel
                    folder: fileDialog.currentFolder
                    nameFilters: ["*.pdf"]
                    showDirs: true
                    showFiles: true
                    showDotAndDotDot: false
                }

                SilicaListView {
                    width: parent.width
                    height: Theme.itemSizeLarge * 5
                    model: folderModel
                    clip: true

                    delegate: ListItem {
                        width: parent.width
                        contentHeight: Theme.itemSizeMedium
                        highlighted: ListView.isCurrentItem

                        onClicked: {
                            if (model.fileIsDir) {
                                fileDialog.currentFolder = model.filePath
                            } else {
                                var alreadyExists = false
                                for (var i = 0; i < selectedFilesModel.count; i++) {
                                    if (selectedFilesModel.get(i).filePath === model.filePath) {
                                        alreadyExists = true
                                        break
                                    }
                                }

                                if (!alreadyExists) {
                                    selectedFilesModel.append({
                                        filePath: model.filePath,
                                        fileName: model.fileName
                                    })
                                }

                                fileDialog.accept()
                            }
                        }

                        Label {
                            text: model.fileName
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }

                Button {
                    text: "Отмена"
                    anchors.horizontalCenter: parent.horizontalCenter
                    onClicked: fileDialog.reject()
                }
            }
        }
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
        }
        spacing: Theme.paddingLarge * scaleFactor

        Column {
            width: parent.width
            spacing: 0

            ListModel {
                id: subjectsModel
            }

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
                            }
                        }
                    }
                }
            }

            Component.onCompleted: {
                listsQuery.subjectsListReceived.connect(function(subjects) {
                    subjectsModel.clear()
                    for (var i = 0; i < subjects.length; i++) {
                        subjectsModel.append({"name": subjects[i]})
                    }
                })
                listsQuery.fetchSubjectsList()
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

                    TextInput {
                        id: topicInput
                        width: parent.width
                        height: scaledSize(40)
                        text: topicName
                        color: topicName === "" ? textColor : primaryColor
                        font {
                            family: "Montserrat"
                            pixelSize: scaledSize(28)
                            weight: Font.Medium
                        }
                        onTextChanged: {
                            topicName = text
                            if (text === "") {
                                placeholderText = "Укажите название темы"
                            } else {
                                placeholderText = ""
                                showTopicError = false
                            }
                        }
                        Text {
                            id: placeholder
                            text: "Укажите название темы"
                            color: textColor
                            visible: topicInput.text === ""
                            font: topicInput.font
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
                visible: showTopicError && topicName === ""
            }
        }

        Item {
            width: parent.width
            height: scaledSize(10)
        }

        Column {
            width: parent.width
            spacing: 0

            Row {
                width: parent.width
                height: scaledSize(40)
                spacing: Theme.paddingMedium * scaleFactor

                Label {
                    text: "Добавить файл"
                    color: primaryColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.Bold
                    }
                    anchors.verticalCenter: parent.verticalCenter
                }

                Item {
                    width: parent.width - labelWidth - plusIconWidth - Theme.paddingLarge * scaleFactor * 2
                    height: 1
                    property real labelWidth: parent.children[0].implicitWidth
                    property real plusIconWidth: scaledSize(50)
                }

                Image {
                    source: "../assets/plus_icon.png"
                    width: scaledSize(50)
                    height: width
                    anchors {
                        verticalCenter: parent.verticalCenter
                        right: parent.right
                        rightMargin: 0
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            pageStack.push(fileDialogComponent)
                        }
                    }
                }
            }

            Item {
                width: parent.width
                height: scaledSize(10)
            }

            Rectangle {
                id: filesContainer
                width: parent.width
                height: mainContent.height - (topicContainer.y + topicContainer.height) - footer.height - scaledSize(50)
                clip: true
                visible: hasFiles
                color: "transparent"

                SilicaListView {
                    id: fileList
                    anchors.fill: parent
                    model: selectedFilesModel
                    clip: true
                    spacing: Theme.paddingSmall * scaleFactor
                    interactive: contentHeight > height

                    delegate: Rectangle {
                        width: fileList.width
                        height: scaledSize(180)
                        radius: scaledSize(20)
                        border.color: primaryColor
                        border.width: 3
                        anchors.margins: Theme.paddingSmall * scaleFactor
                        clip: true

                        Row {
                            anchors.fill: parent
                            anchors.margins: Theme.paddingLarge * scaleFactor
                            spacing: Theme.paddingLarge * scaleFactor

                            Item {
                                width: scaledSize(160)
                                height: parent.height

                                Image {
                                    source: "../assets/pdf_icon.png"
                                    width: parent.width
                                    height: width
                                    anchors.centerIn: parent
                                }
                            }

                            Column {
                                width: parent.width * 0.5
                                height: parent.height
                                spacing: Theme.paddingSmall * scaleFactor

                                Label {
                                    text: model.fileName
                                    color: primaryColor
                                    font.pixelSize: scaledSize(20)
                                    elide: Text.ElideRight
                                    width: parent.width
                                }

                                Label {
                                    text: "Файл #" + (index + 1)
                                    color: textColor
                                    font.pixelSize: scaledSize(20)
                                }
                            }

                            Image {
                                source: "../assets/trash_icon.png"
                                width: scaledSize(62)
                                height: width
                                anchors.verticalCenter: parent.verticalCenter

                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedFilesModel.remove(index)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        Item {
            width: parent.width
            height: scaledSize(20)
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
            id: uploadButton
            width: parent.width * 0.94
            height: scaledSize(93)
            radius: scaledSize(24)
            color: isUploading ? Qt.darker(primaryColor, 1.2) : primaryColor
            anchors {
                horizontalCenter: parent.horizontalCenter
                bottom: parent.top
                bottomMargin: Theme.paddingLarge * scaleFactor
            }
            opacity: isUploading ? 0.7 : 1.0

            Label {
                text: "Загрузить"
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
                enabled: !isUploading
                onClicked: validateAndUpload()
            }

            BusyIndicator {
                anchors {
                    right: parent.right
                    rightMargin: Theme.paddingLarge * scaleFactor
                    verticalCenter: parent.verticalCenter
                }
                size: BusyIndicatorSize.Small
                running: isUploading
                visible: isUploading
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
        z: 100

        Column {
            id: confirmationColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Загрузить файлы?"
                width: parent.width
                wrapMode: Text.Wrap
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: scaledSize(28)
                    weight: Font.DemiBold
                }
            }

            Row {
                anchors.right: parent.right
                spacing: Theme.paddingLarge * scaleFactor

                Label {
                    text: "Отмена"
                    color: warningColor
                    font.pixelSize: scaledSize(28)
                    font.weight: Font.DemiBold
                    MouseArea {
                        anchors.fill: parent
                        onClicked: showConfirmationDialog = false
                    }
                }

                Label {
                    text: "Да"
                    color: confirmColor
                    font.pixelSize: scaledSize(28)
                    font.weight: Font.DemiBold
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            var filePaths = []
                            for (var i = 0; i < selectedFilesModel.count; i++) {
                                filePaths.push(selectedFilesModel.get(i).filePath)
                            }

                            fileUploader.uploadFiles(filePaths, topicName)
                            showConfirmationDialog = false
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: deleteFileDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: deleteFileColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showDeleteFileDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: deleteFileColumn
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
                            hasFiles = false
                            showDeleteFileDialog = false
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: noFilesErrorDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: noFilesColumn.height + 2*Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showNoFilesError
        anchors.centerIn: parent
        z: 1

        Column {
            id: noFilesColumn
            width: parent.width - 2*Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Должно быть загружено не менее одного файла"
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
                    text: "ОК"
                    color: confirmColor
                    font {
                        family: "Montserrat"
                        pixelSize: scaledSize(28)
                        weight: Font.DemiBold
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: showNoFilesError = false
                    }
                }
            }
        }
    }
}
