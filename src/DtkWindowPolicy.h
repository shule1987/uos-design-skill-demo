#pragma once

#include <QObject>
#include <QSet>

QT_BEGIN_NAMESPACE
class QWindow;
QT_END_NAMESPACE

class DtkWindowPolicy : public QObject
{
    Q_OBJECT

public:
    explicit DtkWindowPolicy(QObject *parent = nullptr);

    void trackObject(QObject *object);

protected:
    bool eventFilter(QObject *watched, QEvent *event) override;

private:
    void trackWindow(QWindow *window);
    void scheduleApply(QWindow *window);
    void applyToWindow(QWindow *window);
    static bool shouldManageWindow(const QWindow *window);

    QSet<QObject *> m_trackedObjects;
    QSet<QWindow *> m_trackedWindows;
};
