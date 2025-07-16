import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1
import org.nemomobile.notifications 1.0

Page {
    id: root
    width: 600; height: 400

    ListModel { id: fileListModel }

    FolderListModel {
        id: galleryModel
        folder: "/home/defaultuser/Pictures/Camera"
        nameFilters: ["*.jpg"]
    }

    property bool galleryOpen: false

    function isSelected(url) {
        for (var i = 0; i < fileListModel.count; ++i) {
            if (fileListModel.get(i).fileUrl === url)
                return true
        }
        return false
    }

    Notification {
            id: toast
            isTransient: true
            appIcon: "icon-launcher"
        }

    function showToast(message) {
        toast.previewBody = message
        toast.publish()
    }

    Connections {
        target: pdfHelper

        onPdfSent: {
            showToast("Файл отправлен успешно")
            pageStack.pop()
            pageStack.push(Qt.resolvedUrl("StudentProfilePage.qml"))
        }

        onPdfSendError: {
            showToast(msg)
        }
    }

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Button {
            text: "Выбрать файлы"
            width: parent.width
            onClicked: galleryOpen = true
        }

        Rectangle {
            width: parent.width
            height: Math.min(1000, Math.ceil(fileListModel.count / Math.max(1, Math.floor(root.width / 350))) * 350 + 20)
            color: "#f0f0f0"
            border.color: "#cccccc"
            border.width: 1
            radius: 5

            GridView {
                anchors.fill: parent
                anchors.margins: 5
                model: fileListModel
                cellWidth: 350
                cellHeight: 350

                delegate: Item {
                    width: 300

                    Image {
                        id: preview
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: 300
                        height: 300
                        source: fileUrl
                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        anchors.top: preview.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: fileUrl.split("/").pop()
                        font.pixelSize: 30
                        elide: Text.ElideRight
                        width: 300
                        horizontalAlignment: Text.AlignHCenter
                    }

                    MouseArea {
                        anchors.right: preview.right
                        anchors.top: preview.top
                        width: 60; height: 60
                        onClicked: fileListModel.remove(index)

                        Rectangle {
                            anchors.fill: parent
                            color: "#a00"
                            radius: 30
                            opacity: 0.8

                            Text {
                                text: "✕"
                                anchors.centerIn: parent
                                font.pixelSize: 30
                                color: "white"
                            }
                        }
                    }
                }
            }
        }

        Button {
            text: "Сформировать и отправить PDF"
            width: parent.width
            enabled: fileListModel.count > 0
            onClicked: {
                console.log("Генерируем PDF из", fileListModel.count, "файлов")

                var urls = [];
                for (var i = 0; i < fileListModel.count; ++i)
                    urls.push(fileListModel.get(i).fileUrl);
                pdfHelper.createAndSendPdf(urls);
            }
        }
    }

    Connections {
        target: PdfHelper
        onPdfCreated: {
            console.log("PDF сохранён: " + pdfPath)
            pageStack.push(Qt.resolvedUrl("StudentProfilePage.qml"))
        }
        onPdfCreateError: console.error("Ошибка PDF:", error)
        onPdfSent: console.log("PDF успешно отправлен")
        onPdfSendError: console.error("Ошибка отправки:", error)
    }

    Rectangle {
        id: overlay
        visible: galleryOpen
        anchors.fill: parent
        color: "#00000080"
        z: 100

        Rectangle {
            id: galleryPanel
            anchors.top: parent.top
            anchors.topMargin: 50
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width - 40
            height: parent.height - 160
            radius: 10
            color: "white"

            Button {
                id: cancelButton
                text: "Отмена"
                color: "black"
                anchors.top: parent.top;    anchors.topMargin: 10
                anchors.left: parent.left;  anchors.leftMargin: 10
                onClicked: galleryOpen = false
            }
            Button {
                id: doneButton
                text: "Готово"
                color: "black"
                anchors.top: parent.top;    anchors.topMargin: 10
                anchors.right: parent.right; anchors.rightMargin: 10
                onClicked: galleryOpen = false
            }
            Text {
                text: "Выберите фото"
                font.pixelSize: 44
                anchors.top: parent.top;        anchors.topMargin: 10
                anchors.horizontalCenter: parent.horizontalCenter
                color: "#333"
            }

            GridView {
                id: gridView
                anchors.top: cancelButton.bottom;   anchors.topMargin: 10
                anchors.left: parent.left;         anchors.leftMargin: 10
                anchors.right: parent.right;       anchors.rightMargin: 10
                anchors.bottom: parent.bottom;     anchors.bottomMargin: 10
                cellWidth: (width - 40) / 4
                cellHeight: cellWidth
                model: galleryModel

                delegate: MouseArea {
                    width: gridView.cellWidth
                    height: gridView.cellHeight
                    property string fullUrl: "file://" + filePath

                    onClicked: {
                        var idx = -1
                        for (var i = 0; i < fileListModel.count; ++i) {
                            if (fileListModel.get(i).fileUrl === fullUrl) {
                                idx = i; break
                            }
                        }
                        if (idx === -1) {
                            fileListModel.append({ fileUrl: fullUrl })
                            console.log("Добавлено:", fullUrl)
                        } else {
                            fileListModel.remove(idx)
                            console.log("Удалено:", fullUrl)
                        }
                    }

                    Image {
                        anchors.fill: parent
                        source: fullUrl
                        fillMode: Image.PreserveAspectCrop
                    }

                    Rectangle {
                        anchors.top: parent.top
                        anchors.right: parent.right
                        width: 60; height: 60; radius: 30
                        color: "#4CAF50"
                        visible: isSelected(fullUrl)
                        opacity: 0.8

                        Text {
                            text: "✓"
                            anchors.centerIn: parent
                            font.pixelSize: 30
                            color: "white"
                        }
                    }
                }
            }
        }
    }
}
