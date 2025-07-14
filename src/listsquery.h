#ifndef LISTSQUERY_H
#define LISTSQUERY_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QStringList>

class ListsQuery : public QObject
{
    Q_OBJECT
public:
    explicit ListsQuery(QNetworkAccessManager* manager, QObject *parent = nullptr);

    Q_INVOKABLE void fetchGroupsList();
    Q_INVOKABLE void fetchSubjectsList();

signals:
    void groupsListReceived(const QStringList &groups);
    void subjectsListReceived(const QStringList &subjects);

private:
    QNetworkAccessManager* manager;
};

#endif // LISTSQUERY_H
