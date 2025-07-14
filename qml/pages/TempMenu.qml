import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: menu
    allowedOrientations: Orientation.All

    Column {
        anchors.centerIn: parent
        spacing: Theme.paddingLarge

        Button {
            text: "Просмотр заданий"
            onClicked: pageStack.push(Qt.resolvedUrl("AssignmentViewPage.qml"))
        }

        Button {
            text: "Фото работы"
            onClicked: pageStack.push(Qt.resolvedUrl("CameraSubmissionPage.qml"))
        }

        Button {
            text: "Просмотр решений"
            onClicked: pageStack.push(Qt.resolvedUrl("SubmissionPage.qml"))
        }

        Button {
            text: "Банк заданий"
            onClicked: pageStack.push(Qt.resolvedUrl("TaskBankPage.qml"))
        }

        Button {
            text: "Добавление заданий"
            onClicked: pageStack.push(Qt.resolvedUrl("TaskBankEditPage.qml"))
        }

        Button {
            text: "Загрузка заданий"
            onClicked: pageStack.push(Qt.resolvedUrl("UploadTasksPage.qml"))
        }
        Button {
            text: "Добавление заданий"
            onClicked: pageStack.push(Qt.resolvedUrl("GetTasksPage.qml"))
        }

        Button {
            text: "Загрузка заданий"
            onClicked: pageStack.push(Qt.resolvedUrl("CreateRoomPage.qml"))
        }
    }
}
