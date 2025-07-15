#include <auroraapp.h>
#include <QtQuick>
#include "accountquery.h"
#include "listsquery.h"
#include "appsettings.h"
#include "fileuploader.h"
#include "bankquery.h"

int main(int argc, char *argv[])
{
    QScopedPointer<QGuiApplication> application(Aurora::Application::application(argc, argv));
    application->setOrganizationName(QStringLiteral("com.sesia"));
    application->setApplicationName(QStringLiteral("TechCheck"));

    QScopedPointer<QQuickView> view(Aurora::Application::createView());

    QString documentsPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation);
    QNetworkAccessManager* manager = new QNetworkAccessManager();
    AccountQuery* accountQuery = new AccountQuery(manager, view.data());
    ListsQuery* listsQuery = new ListsQuery(manager, view.data());
    AppSettings* appSettings = new AppSettings(view.data());
    FileUploader* fileUploader = new FileUploader(manager, view.data());
    BankQuery* bankQuery = new BankQuery(manager, view.data());

    fileUploader->setListsQuery(listsQuery);

    view->rootContext()->setContextProperty("documentPath", documentsPath);

    view->rootContext()->setContextProperty("accountQuery", accountQuery);
    view->rootContext()->setContextProperty("listsQuery", listsQuery);
    view->rootContext()->setContextProperty("appSettings", appSettings);
    view->rootContext()->setContextProperty("fileUploader", fileUploader);
    view->rootContext()->setContextProperty("bankQuery", bankQuery);

    view->setSource(Aurora::Application::pathTo(QStringLiteral("qml/TechCheck.qml")));
    view->show();

    return application->exec();
}
