#include <auroraapp.h>
#include <QtQuick>
#include "accountquery.h"
#include "listsquery.h"
#include "appsettings.h"
#include "fileuploader.h"
#include "bankquery.h"
#include "roomquery.h"
#include "roomjoinquery.h"
#include "filedownloader.h"
#include "checkinquery.h"
#include "pdfhelper.h"
#include "bankquery.h"
#include "downloader.h"

int main(int argc, char *argv[])
{
    QScopedPointer<QGuiApplication> application(Aurora::Application::application(argc, argv));
    application->setOrganizationName(QStringLiteral("com.sesia"));
    application->setApplicationName(QStringLiteral("TechCheck"));

    QScopedPointer<QQuickView> view(Aurora::Application::createView());

    QString documentsPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    QNetworkAccessManager* manager = new QNetworkAccessManager();

    AccountQuery* accountQuery = new AccountQuery(manager, view.data());
    CheckInQuery* checkInQuery = new CheckInQuery(manager, view.data());
    ListsQuery* listsQuery = new ListsQuery(manager, view.data());
    AppSettings* appSettings = new AppSettings(view.data());
    FileUploader* fileUploader = new FileUploader(manager, view.data());
    BankQuery* bankQuery = new BankQuery(manager, view.data());
    RoomQuery* roomQuery = new RoomQuery(manager, view.data());
    RoomJoinQuery* roomJoinQuery = new RoomJoinQuery(manager, view.data());
    FileDownloader* fileDownloader = new FileDownloader(view.data());
    Downloader* downloader = new Downloader(view.data());
    PdfHelper* pdfHelper = new PdfHelper(view.data());

    fileUploader->setListsQuery(listsQuery);

    view->rootContext()->setContextProperty("documentPath", documentsPath);
    view->rootContext()->setContextProperty("accountQuery", accountQuery);
    view->rootContext()->setContextProperty("checkInQuery", checkInQuery);
    view->rootContext()->setContextProperty("listsQuery", listsQuery);
    view->rootContext()->setContextProperty("appSettings", appSettings);
    view->rootContext()->setContextProperty("fileUploader", fileUploader);
    view->rootContext()->setContextProperty("bankQuery", bankQuery);
    view->rootContext()->setContextProperty("roomQuery", roomQuery);
    view->rootContext()->setContextProperty("roomJoinQuery", roomJoinQuery);
    view->rootContext()->setContextProperty("fileDownloader", fileDownloader);
    view->rootContext()->setContextProperty("downloader", downloader);
    view->rootContext()->setContextProperty("pdfHelper", pdfHelper);

    view->setSource(Aurora::Application::pathTo(QStringLiteral("qml/TechCheck.qml")));
    view->show();

    return application->exec();
}
