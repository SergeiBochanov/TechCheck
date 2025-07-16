import QtQuick 2.0
import Sailfish.Silica 1.0
import ru.omp.amberpdf 1.0

Page {
    id: assignmentViewPage
    allowedOrientations: Orientation.All

    property int currentPage: 0
    property real minScale: 1.0
    property real maxScale: 3.0
    property real scaleStep: 0.2

    property string documentPath: ""

    onStatusChanged: {
        if (status === PageStatus.Active && appSettings.lastDownloadedFile !== "") {
            documentPath = appSettings.lastDownloadedFile
            console.log("Загружаем PDF:", documentPath)
        }
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: contentColumn.height
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: contentColumn
            width: parent.width
            spacing: Theme.paddingLarge

            Rectangle {
                width: parent.width
                height: Theme.itemSizeLarge
                color: "#13335A"

                Label {
                    text: qsTr("Дискретная математика.\nКонтрольная работа №2")
                    anchors.centerIn: parent
                    wrapMode: Text.WordWrap
                    color: "white"
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Bold
                }
            }

            Label {
                text: qsTr("Осталось времени: 00:22:43")
                anchors.horizontalCenter: parent.horizontalCenter
                color: "#13335A"
                font.pixelSize: Theme.fontSizeMedium
                font.weight: Font.Bold
            }

            // === PDF Зона управления и просмотра ===
            Column {
                width: parent.width
                spacing: Theme.paddingMedium
                anchors.horizontalCenter: parent.horizontalCenter

                // Кнопки управления
                Row {
                    spacing: Theme.paddingMedium
                    anchors.horizontalCenter: parent.horizontalCenter

                    Button {
                        text: "−"
                        onClicked: {
                            var newScale = pdfView.scale - scaleStep
                            pdfView.scale = Math.max(minScale, newScale)
                            pdfView.x = 0
                            pdfView.y = 0
                        }
                    }
                    Button {
                        text: "+"
                        onClicked: {
                            var newScale = pdfView.scale + scaleStep
                            pdfView.scale = Math.min(maxScale, newScale)
                        }
                    }

                    Button {
                        text: "◀"
                        onClicked: {
                            if (currentPage > 0) {
                                currentPage--
                                pdfView.pageRange = (currentPage + 1) + "-" + (currentPage + 1)
                                pdfView.goToPage(currentPage)
                            }
                        }
                    }
                    Label {
                        text: (currentPage + 1) + " / " + pdfView.count
                        verticalAlignment: Text.AlignVCenter
                        color: "#13335A"
                    }
                    Button {
                        text: "▶"
                        onClicked: {
                            if (currentPage < pdfView.count - 1) {
                                currentPage++
                                pdfView.pageRange = (currentPage + 1) + "-" + (currentPage + 1)
                                pdfView.goToPage(currentPage)
                            }
                        }
                    }

                    Button {
                        text: "✕"
                        onClicked: pageStack.pop()
                    }
                }

                PdfDocument {
                    id: pdfDoc
                    path: documentPath
                }

                Rectangle {
                    id: pdfContainer
                    width: parent.width - 2 * Theme.horizontalPageMargin
                    height: (width / 1.414)  // A4 пропорции
                    color: "white"
                    border.color: "gray"
                    border.width: 1
                    clip: true

                    PdfView {
                        id: pdfView
                        anchors.fill: parent
                        documentProvider: pdfDoc
                        pageRange: (currentPage + 1) + "-" + (currentPage + 1)
                        scale: minScale
                        clip: true

                        MouseArea {
                            id: dragArea
                            anchors.fill: parent
                            enabled: pdfView.scale > minScale
                            drag.target: pdfView
                            drag.axis: Drag.XAndYAxis

                            onPressed: {
                                if (pdfView.scale > minScale) {
                                    drag.minimumX = -((pdfView.contentWidth * pdfView.scale) - pdfContainer.width) / 2
                                    drag.maximumX = -drag.minimumX
                                    drag.minimumY = -((pdfView.contentHeight * pdfView.scale) - pdfContainer.height) / 2
                                    drag.maximumY = -drag.minimumY
                                }
                            }
                        }

                        onCountChanged: {
                            currentPage = 0
                            pageRange = "1-1"
                            goToPage(0)
                        }

                        onStatusChanged: {
                            if (status === PdfDocument.Error)
                                console.log("Ошибка загрузки PDF")
                        }
                    }
                }

                Label {
                    visible: pdfView.status === PdfDocument.Ready
                    text: "Задание загружено"
                    color: "#13335A"
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }

            // === Кнопка Завершить ===
            Rectangle {
                width: parent.width - 3 * Theme.horizontalPageMargin
                height: Theme.itemSizeMedium
                radius: height * 0.32
                color: "#13335A"
                anchors.horizontalCenter: parent.horizontalCenter

                Label {
                    text: qsTr("Завершить")
                    anchors.centerIn: parent
                    color: "white"
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Bold
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("SendSolution.qml"))
                    }
                }
            }
        }
    }
}
