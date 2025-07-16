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

    property string documentUrl: ""
    property string documentPath: ""

    onStatusChanged: {
        if (status === PageStatus.Active) {
            if (appSettings.lastDownloadedFile !== "") {
                documentPath = appSettings.lastDownloadedFile
                console.log("Загружаем PDF:", documentPath)
            } else {
                console.log("Файл не найден в настройках")
            }
        }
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
            width: parent.width
            height: Screen.height * 0.09
            color: "#13335A"

            Label {
                text: qsTr("Дискретная математика.\nКонтрольная работа №2")
                anchors.centerIn: parent
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.WordWrap
                color: "white"
                font {
                    family: "Montserrat"
                    pixelSize: Theme.fontSizeMedium
                    weight: Font.Bold
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.09
            color: "white"

            Column {
                anchors.fill: parent
                anchors.margins: Theme.paddingLarge
                spacing: Theme.paddingMedium

                Label {
                    text: qsTr("Ваш вариант: 24")
                    color: "#13335A"
                    font {
                        family: "Montserrat"
                        pixelSize: Theme.fontSizeMedium
                        weight: Font.Bold
                    }
                }

                Label {
                    text: qsTr("Осталось времени: 00:22:43")
                    color: "#13335A"
                    font {
                        family: "Montserrat"
                        pixelSize: Theme.fontSizeMedium
                        weight: Font.Bold
                    }
                }
            }
        }

        Rectangle {
            width: parent.width
            height: Screen.height * 0.77
            color: "#DAECEC"
            radius: 35

            Column {
                width: parent.width
                anchors.centerIn: parent
                spacing: Theme.paddingLarge

                Row {
                    width: parent.width - 3 * Theme.horizontalPageMargin
                    spacing: Theme.paddingLarge * 2.5
                    anchors.horizontalCenter: parent.horizontalCenter

                    Row {
                        spacing: Theme.paddingSmall
                        Button {
                            width: Theme.itemSizeSmall
                            height: Theme.itemSizeSmall
                            text: "−"
                            color: "#13335A"
                            onClicked: {
                                var newScale = pdfView.scale - scaleStep
                                if (newScale < minScale) newScale = minScale
                                pdfView.scale = newScale
                                pdfView.x = 0
                                pdfView.y = 0
                            }
                        }

                        Button {
                            width: Theme.itemSizeSmall
                            height: Theme.itemSizeSmall
                            text: "+"
                            color: "#13335A"
                            onClicked: {
                                var newScale = pdfView.scale + scaleStep
                                if (newScale > maxScale) newScale = maxScale
                                pdfView.scale = newScale
                            }
                        }
                    }

                    Row {
                        spacing: Theme.paddingSmall
                        Button {
                            width: Theme.itemSizeSmall * 0.75
                            height: Theme.itemSizeSmall
                            text: "◀"
                            color: "#13335A"
                            onClicked: {
                                if (currentPage > 0) {
                                    currentPage--
                                    pdfView.pageRange = (currentPage + 1) + "-" + (currentPage + 1)
                                    pdfView.goToPage(currentPage)
                                }
                            }
                        }

                        Rectangle {
                            width: Theme.itemSizeMedium
                            height: Theme.itemSizeSmall
                            color: "white"

                            Label {
                                text: (currentPage + 1) + " / " + pdfView.count
                                anchors.centerIn: parent
                                color: "#13335A"
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }

                        Button {
                            width: Theme.itemSizeSmall * 0.75
                            height: Theme.itemSizeSmall
                            text: "▶"
                            color: "#13335A"
                            onClicked: {
                                if (currentPage < pdfView.count - 1) {
                                    currentPage++
                                    pdfView.pageRange = (currentPage + 1) + "-" + (currentPage + 1)
                                    pdfView.goToPage(currentPage)
                                }
                            }
                        }
                    }

                    Row {
                        Button {
                            width: Theme.itemSizeSmall
                            height: Theme.itemSizeSmall
                            text: "✕"
                            color: "#13335A"
                            onClicked: console.log("Клик!")
                        }
                    }
                }

                PdfDocument {
                    id: pdfDoc
                    path: documentPath
                }

                Rectangle {
                    id: pdfContainer
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 3 * Theme.horizontalPageMargin
                    height: width * 1.414  // Пропорции A4
                    color: "white"
                    border.color: "gray"
                    border.width: 1
                    clip: true

                    PdfView {
                        id: pdfView
                        anchors.fill: parent
                        documentProvider: pdfDoc
                        pageRange: (currentPage + 1) + "-" + (currentPage + 1)
                        clip: true
                        scale: minScale

                        MouseArea {
                            id: dragArea
                            anchors.fill: parent
                            enabled: pdfView.scale > minScale
                            drag.target: pdfView
                            drag.axis: Drag.XAndYAxis

                            onPressed: {
                                if (pdfView.scale > minScale) {
                                    drag.minimumX = -((pdfView.contentWidth * pdfView.scale) - pdfContainer.width) / 2
                                    drag.maximumX = ((pdfView.contentWidth * pdfView.scale) - pdfContainer.width) / 2
                                    drag.minimumY = -((pdfView.contentHeight * pdfView.scale) - pdfContainer.height) / 2
                                    drag.maximumY = ((pdfView.contentHeight * pdfView.scale) - pdfContainer.height) / 2
                                }
                            }
                        }

                        onStatusChanged: {
                            if (status === PdfDocument.Error)
                                console.log("Ошибка загрузки PDF")
                        }

                        onCountChanged: {
                            console.log("PDF загружен, страниц:", count)
                            currentPage = 0
                            pdfView.pageRange = "1-1"
                            pdfView.goToPage(0)
                        }
                    }
                }

                Label {
                    visible: pdfView.status === PdfDocument.Ready
                    text: "Задание загружено"
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: "#13335A"
                    font.pixelSize: Theme.fontSizeSmall
                }

                Rectangle {
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width - 3 * Theme.horizontalPageMargin
                    height: Theme.itemSizeMedium
                    radius: height * 0.32
                    color: "#13335A"

                    Label {
                        text: qsTr("Завершить")
                        anchors.centerIn: parent
                        color: "white"
                        font {
                            family: "Montserrat"
                            pixelSize: Theme.fontSizeMedium
                            weight: Font.Bold
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            console.log("Кнопка Завершить нажата")
                        }
                    }
                }
            }
        }
    }
}
