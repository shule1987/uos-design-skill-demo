#pragma once

#include <QObject>
#include <QPointer>
#include <QSet>
#include <QStringList>
#include <QVector>

#include <functional>

class QQuickItem;
class QQuickWindow;

class VisualAuditRunner : public QObject
{
    Q_OBJECT

public:
    VisualAuditRunner(QQuickWindow *window, QObject *rootObject, QObject *parent = nullptr);

    void start();

signals:
    void finished(int exitCode);

private:
    struct Scenario {
        int navigationIndex = 0;
        int width = 0;
        int height = 0;
    };

    void prepareScenarios();
    void runNextScenario();
    void auditCurrentScenario();

    QString currentPageName() const;
    void collectOverflowFindings(QQuickItem *item);
    void collectTextFindings(QQuickItem *item);
    void collectRowOverlapFindings(QQuickItem *item);
    void collectCardRowFindings(QQuickItem *item);
    void traverseItems(QQuickItem *item, const std::function<void(QQuickItem *)> &visitor) const;
    void recordFinding(const QString &code, const QString &detail);

    QPointer<QQuickWindow> m_window;
    QPointer<QObject> m_rootObject;
    QVector<Scenario> m_scenarios;
    int m_nextScenarioIndex = 0;
    QString m_pageName;
    int m_pageWidth = 0;
    QStringList m_findings;
    QSet<QString> m_dedup;
    bool m_started = false;
};
