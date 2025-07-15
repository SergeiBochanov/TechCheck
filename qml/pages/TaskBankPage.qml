import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: bankPage
    allowedOrientations: Orientation.All

    property color primaryColor: "#13335A"
    property color secondaryColor: "#DAECEC"
    property color textColor: "#888888"
    property color activeColor: "#13335A"
    property color inactiveColor: "#888888"
    property color dividerColor: "#E0E0E0"
    property color warningColor: "#E72E50"
    property color confirmColor: "#00E64E"

    property bool showDeleteDialog: false
    property int folderToDeleteId: -1
    property string currentSubject: ""

    property real scaleFactor: Math.min(width / 576, height / 1280)
    property int baseFontSize: 16 * scaleFactor

    property var subjectNames: ({})
    property bool isLoading: true
    property int pendingSubjects: 0

    function scaledSize(baseSize) {
        return Math.round(baseSize * scaleFactor)
    }

    function createGroupedModel() {
        var grouped = {};
        for (var i = 0; i < foldersModel.count; i++) {
            var folder = foldersModel.get(i);
            if (!grouped[folder.subject_id]) {
                grouped[folder.subject_id] = [];
            }
            grouped[folder.subject_id].push(folder);
        }
        return Object.keys(grouped).map(function(key) {
            return { subject_id: key, folders: grouped[key] };
        });
    }

    function loadSubjectNames() {
        var subjectIds = [];
        for (var i = 0; i < foldersModel.count; i++) {
            var subjectId = foldersModel.get(i).subject_id;
            if (subjectIds.indexOf(subjectId) === -1) {
                subjectIds.push(subjectId);
            }
        }
        pendingSubjects = subjectIds.length;

        if (pendingSubjects === 0) {
            isLoading = false;
            return;
        }

        for (var j = 0; j < subjectIds.length; j++) {
            bankQuery.getSubject(subjectIds[j]);
        }
    }

    ListModel {
        id: foldersModel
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
        visible: !isLoading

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
        contentHeight: mainContent.height
        anchors {
            top: header.bottom
            topMargin: Theme.paddingLarge * scaleFactor
            horizontalCenter: parent.horizontalCenter
        }
        clip: true
        visible: !isLoading

        Column {
            id: mainContent
            width: parent.width
            spacing: Theme.paddingLarge * scaleFactor

            Repeater {
                id: subjectsRepeater
                model: createGroupedModel()

                delegate: Rectangle {
                    width: mainContent.width * 0.98
                    height: scaledSize(80) + Math.ceil(modelData.folders.length / 3) * (scaledSize(200) + scaledSize(40)) + Theme.paddingLarge * scaleFactor
                    radius: scaledSize(32)
                    color: secondaryColor
                    anchors.horizontalCenter: parent.horizontalCenter

                    Column {
                        width: parent.width
                        spacing: Theme.paddingMedium * scaleFactor

                        Item {
                            width: parent.width
                            height: scaledSize(80)

                            Label {
                                text: subjectNames[modelData.subject_id] || "Предмет " + modelData.subject_id
                                anchors {
                                    left: parent.left
                                    leftMargin: Theme.paddingLarge * scaleFactor
                                    verticalCenter: parent.verticalCenter
                                }
                                color: primaryColor
                                font {
                                    family: "Montserrat"
                                    pixelSize: scaledSize(28)
                                    weight: Font.DemiBold
                                }
                            }

                            Rectangle {
                                anchors {
                                    left: parent.left
                                    right: parent.right
                                    bottom: parent.bottom
                                }
                                height: scaledSize(4)
                                color: "#AAC0C0"
                            }
                        }

                        Column {
                            width: parent.width
                            spacing: Theme.paddingLarge * scaleFactor

                            Grid {
                                width: parent.width
                                columns: 3
                                spacing: Theme.paddingMedium * scaleFactor

                                Repeater {
                                    model: modelData.folders
                                    delegate: Column {
                                        width: parent.width / 3 - Theme.paddingMedium * scaleFactor
                                        spacing: (Theme.paddingSmall * scaleFactor) / 2

                                        Image {
                                            source: "../assets/papka.png"
                                            width: scaledSize(141)
                                            height: width
                                            anchors.horizontalCenter: parent.horizontalCenter

                                            MouseArea {
                                                anchors.fill: parent
                                                onClicked: {
                                                    var folderPage = pageStack.push(Qt.resolvedUrl("FolderContentsPage.qml"), {
                                                        folderId: modelData.id,
                                                        folderName: modelData.name
                                                    });
                                                }
                                            }
                                        }

                                        Label {
                                            text: modelData.name
                                            color: primaryColor
                                            font {
                                                family: "Montserrat"
                                                pixelSize: scaledSize(18)
                                                weight: Font.DemiBold
                                            }
                                            anchors.horizontalCenter: parent.horizontalCenter
                                        }

                                        Row {
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            spacing: Theme.paddingSmall * scaleFactor
                                            anchors.rightMargin: Theme.paddingMedium * scaleFactor

                                            Image {
                                                source: "../assets/trash_icon.png"
                                                width: scaledSize(62)
                                                height: width

                                                MouseArea {
                                                    anchors.fill: parent
                                                    onClicked: {
                                                        folderToDeleteId = modelData.id;
                                                        currentSubject = modelData.name;
                                                        showDeleteDialog = true;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: deleteDialog
        width: Math.min(parent.width * 0.9, scaledSize(500))
        height: dialogColumn.height + 2 * Theme.paddingLarge * scaleFactor
        radius: scaledSize(24)
        color: Qt.rgba(primaryColor.r, primaryColor.g, primaryColor.b, 0.9)
        visible: showDeleteDialog
        anchors.centerIn: parent
        z: 1

        Column {
            id: dialogColumn
            width: parent.width - 2 * Theme.paddingLarge * scaleFactor
            spacing: Theme.paddingLarge * scaleFactor
            anchors.centerIn: parent

            Label {
                text: "Удалить группу \"" + currentSubject + "\"?"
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
                        onClicked: showDeleteDialog = false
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
                            bankQuery.deleteFolder(folderToDeleteId);
                            showDeleteDialog = false;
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
        onFoldersReceived: {
            foldersModel.clear();
            for (var i = 0; i < folders.length; i++) {
                foldersModel.append({
                    id: folders[i].id,
                    subject_id: folders[i].subject_id,
                    name: folders[i].name
                });
            }
            loadSubjectNames();
        }

        onFolderDeleted: {
            var ownerId = parseInt(appSettings.userId);
            if (!isNaN(ownerId)) {
                bankQuery.getFolders(ownerId);
            }
        }

        onSubjectReceived: {
            if (subject && subject.id !== undefined && subject.name !== undefined) {
                var updatedNames = subjectNames;
                updatedNames[subject.id] = subject.name;
                subjectNames = updatedNames;

                pendingSubjects -= 1;

                if (pendingSubjects === 0) {
                    isLoading = false;
                    subjectsRepeater.model = createGroupedModel();
                }
            }
        }
    }

    Component.onCompleted: {
        var ownerId = parseInt(appSettings.userId);
        if (!isNaN(ownerId)) {
            bankQuery.getFolders(ownerId);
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
                    source: "../assets/bank_active.png"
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
}
