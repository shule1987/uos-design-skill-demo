#include "DtkWindowPolicy.h"

#include <QChildEvent>
#include <QEvent>
#include <QPointer>
#include <QSet>
#include <QTimer>
#include <QWindow>

#include <DPlatformHandle>
#include <DWindowManagerHelper>

DGUI_USE_NAMESPACE

DtkWindowPolicy::DtkWindowPolicy(QObject *parent)
    : QObject(parent)
{
}

void DtkWindowPolicy::trackObject(QObject *object)
{
    if (!object || m_trackedObjects.contains(object))
        return;

    m_trackedObjects.insert(object);
    object->installEventFilter(this);

    connect(object, &QObject::destroyed, this, [this, object]() {
        m_trackedObjects.remove(object);
        if (auto *window = qobject_cast<QWindow *>(object))
            m_trackedWindows.remove(window);
    });

    if (auto *window = qobject_cast<QWindow *>(object))
        trackWindow(window);

    const QObjectList children = object->children();
    for (QObject *child : children)
        trackObject(child);
}

bool DtkWindowPolicy::eventFilter(QObject *watched, QEvent *event)
{
    if (event->type() == QEvent::ChildAdded) {
        auto *childEvent = static_cast<QChildEvent *>(event);
        if (QObject *child = childEvent->child()) {
            QPointer<QObject> guardedChild(child);
            QTimer::singleShot(0, this, [this, guardedChild]() {
                if (guardedChild)
                    trackObject(guardedChild);
            });
        }
    }

    if (auto *window = qobject_cast<QWindow *>(watched)) {
        switch (event->type()) {
        case QEvent::Show:
        case QEvent::Expose:
        case QEvent::PlatformSurface:
        case QEvent::WinIdChange:
            scheduleApply(window);
            break;
        default:
            break;
        }
    }

    return QObject::eventFilter(watched, event);
}

void DtkWindowPolicy::trackWindow(QWindow *window)
{
    if (!window || m_trackedWindows.contains(window))
        return;

    m_trackedWindows.insert(window);

    connect(window, &QWindow::visibleChanged, this, [this, window](bool visible) {
        if (visible)
            scheduleApply(window);
    });

    scheduleApply(window);
}

void DtkWindowPolicy::scheduleApply(QWindow *window)
{
    if (!window)
        return;

    QPointer<QWindow> guardedWindow(window);
    const auto applyLater = [this, guardedWindow]() {
        if (guardedWindow)
            applyToWindow(guardedWindow);
    };

    QTimer::singleShot(0, this, applyLater);
    QTimer::singleShot(160, this, applyLater);
}

void DtkWindowPolicy::applyToWindow(QWindow *window)
{
    if (!shouldManageWindow(window) || !window->isVisible())
        return;

    if (DPlatformHandle::isDXcbPlatform())
        DPlatformHandle::enableDXcbForWindow(window);

    if (!DWindowManagerHelper::instance()->hasNoTitlebar())
        return;

    if (!DPlatformHandle::isEnabledNoTitlebar(window))
        DPlatformHandle::setEnabledNoTitlebarForWindow(window, true);
}

bool DtkWindowPolicy::shouldManageWindow(const QWindow *window)
{
    if (!window)
        return false;

    switch (window->type()) {
    case Qt::Window:
    case Qt::Dialog:
    case Qt::Sheet:
    case Qt::Drawer:
        return true;
    default:
        return false;
    }
}
