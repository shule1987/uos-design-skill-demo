#include <QGuiApplication>
#include <QQmlContext>
#include <QQmlApplicationEngine>
#include <QMetaObject>
#include <QObject>
#include <QScopedPointer>
#include <QQuickWindow>
#include <QStringList>
#include <QTimer>
#include <QVariantMap>

#include <cstdio>
#include <functional>

#include "DtkWindowPolicy.h"
#include "DesktopDemoBridge.h"
#include "VisualAuditRunner.h"

namespace {

void openRequestedAuxiliaryWindows(QObject *rootObject)
{
    if (!rootObject) {
        return;
    }

    if (qEnvironmentVariableIsSet("UOS_DEMO_OPEN_TITLEBAR_PREVIEW")) {
        QMetaObject::invokeMethod(rootObject, "openTitleBarPreview");
    }

    const QString openScenes = qEnvironmentVariable("UOS_DEMO_OPEN_SCENES").trimmed();
    if (!openScenes.isEmpty()) {
        const QStringList sceneKeys = openScenes.split(',', Qt::SkipEmptyParts);
        for (const QString &sceneKey : sceneKeys) {
            QMetaObject::invokeMethod(rootObject,
                                      "openSceneWindow",
                                      Q_ARG(QVariant, sceneKey.trimmed()));
        }
    }
}

bool wantsAuxiliaryWindows()
{
    return qEnvironmentVariableIsSet("UOS_DEMO_OPEN_TITLEBAR_PREVIEW")
        || !qEnvironmentVariable("UOS_DEMO_OPEN_SCENES").trimmed().isEmpty();
}

bool wantsVisualAudit()
{
    return qEnvironmentVariableIsSet("UOS_DESIGN_VISUAL_AUDIT");
}

QString visualAuditSceneKey()
{
    return qEnvironmentVariable("UOS_DESIGN_VISUAL_AUDIT_SCENE_KEY").trimmed();
}

QObject *lookupSceneWindowObject(QObject *rootObject, const QString &sceneKey)
{
    if (!rootObject || sceneKey.isEmpty()) {
        return nullptr;
    }

    QVariant windowVariant;
    const bool invoked = QMetaObject::invokeMethod(rootObject,
                                                   "sceneWindowObject",
                                                   Q_RETURN_ARG(QVariant, windowVariant),
                                                   Q_ARG(QVariant, sceneKey));
    if (invoked) {
        if (QObject *windowObject = windowVariant.value<QObject *>()) {
            return windowObject;
        }
    }

    const QVariantMap sceneWindows = rootObject->property("sceneWindows").toMap();
    if (sceneWindows.contains(sceneKey)) {
        return sceneWindows.value(sceneKey).value<QObject *>();
    }

    return nullptr;
}

void scheduleRequestedAuxiliaryWindows(QObject *rootObject)
{
    if (!rootObject) {
        return;
    }

    if (!wantsAuxiliaryWindows()) {
        return;
    }

    if (rootObject->property("_codexAuxiliaryWindowsScheduled").toBool()) {
        return;
    }

    rootObject->setProperty("_codexAuxiliaryWindowsScheduled", true);

    QTimer::singleShot(300, rootObject, [rootObject]() {
        if (rootObject->property("_codexAuxiliaryWindowsOpened").toBool()) {
            return;
        }

        openRequestedAuxiliaryWindows(rootObject);
        rootObject->setProperty("_codexAuxiliaryWindowsOpened", true);
    });
}

}

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setOrganizationName(QStringLiteral("Codex"));
    app.setOrganizationDomain(QStringLiteral("local.demo"));
    app.setApplicationName(QStringLiteral("UOS Design Skill Demo"));
    app.setApplicationVersion(QStringLiteral("0.1.0"));

    QQmlApplicationEngine engine;
    DesktopDemoBridge demoBridge;
    DtkWindowPolicy windowPolicy;
    engine.rootContext()->setContextProperty(QStringLiteral("DesktopDemoBridge"), &demoBridge);
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(EXIT_FAILURE); },
        Qt::QueuedConnection);
    engine.loadFromModule(QStringLiteral("SkillDemo"), QStringLiteral("Main"));

    for (QObject *root : engine.rootObjects())
        windowPolicy.trackObject(root);

    auto *rootObject = engine.rootObjects().value(0);
    QScopedPointer<VisualAuditRunner> visualAuditRunner;
    std::function<void(int)> sceneAuditStarter;
    std::fprintf(stderr,
                 "VISUAL_AUDIT_INFO rootObject=%s\n",
                 rootObject ? rootObject->metaObject()->className() : "null");

    if (auto *mainWindow = qobject_cast<QQuickWindow *>(rootObject);
        mainWindow && wantsVisualAudit()) {
        std::fprintf(stderr,
                     "VISUAL_AUDIT_INFO mainWindow-ready visible=%d\n",
                     mainWindow->isVisible() ? 1 : 0);
        const QString auditSceneKey = visualAuditSceneKey();
        if (auditSceneKey.isEmpty()) {
            visualAuditRunner.reset(new VisualAuditRunner(mainWindow, rootObject));
            QObject::connect(visualAuditRunner.data(),
                             &VisualAuditRunner::finished,
                             &app,
                             &QCoreApplication::exit,
                             Qt::QueuedConnection);

            QObject::connect(mainWindow,
                             &QQuickWindow::visibleChanged,
                             mainWindow,
                             [runner = visualAuditRunner.data(), mainWindow]() {
                                 std::fprintf(stderr,
                                              "VISUAL_AUDIT_INFO visibleChanged visible=%d\n",
                                              mainWindow->isVisible() ? 1 : 0);
                                 if (runner && mainWindow->isVisible()) {
                                     QTimer::singleShot(0, runner, &VisualAuditRunner::start);
                                 }
                             });

            if (mainWindow->isVisible()) {
                QTimer::singleShot(0, visualAuditRunner.data(), &VisualAuditRunner::start);
            }
        } else {
            sceneAuditStarter = [&app,
                                 &sceneAuditStarter,
                                 &visualAuditRunner,
                                 auditSceneKey,
                                 rootObject](int remainingAttempts) {
                QObject *sceneObject = lookupSceneWindowObject(rootObject, auditSceneKey);
                auto *sceneWindow = qobject_cast<QQuickWindow *>(sceneObject);
                if (!sceneWindow) {
                    if (remainingAttempts <= 0) {
                        std::fprintf(stderr,
                                     "VISUAL_AUDIT_INFO scene-window-missing key=%s\n",
                                     auditSceneKey.toUtf8().constData());
                        QCoreApplication::exit(1);
                        return;
                    }

                    QTimer::singleShot(200,
                                       rootObject,
                                       [remainingAttempts, &sceneAuditStarter]() {
                                           sceneAuditStarter(remainingAttempts - 1);
                                       });
                    return;
                }

                if (!visualAuditRunner) {
                    std::fprintf(stderr,
                                 "VISUAL_AUDIT_INFO scene-window-ready key=%s visible=%d\n",
                                 auditSceneKey.toUtf8().constData(),
                                 sceneWindow->isVisible() ? 1 : 0);
                    visualAuditRunner.reset(new VisualAuditRunner(sceneWindow, sceneWindow));
                    QObject::connect(visualAuditRunner.data(),
                                     &VisualAuditRunner::finished,
                                     &app,
                                     &QCoreApplication::exit,
                                     Qt::QueuedConnection);

                    QObject::connect(sceneWindow,
                                     &QQuickWindow::visibleChanged,
                                     sceneWindow,
                                     [runner = visualAuditRunner.data(), sceneWindow]() {
                                         if (runner && sceneWindow->isVisible()) {
                                             QTimer::singleShot(0, runner, &VisualAuditRunner::start);
                                         }
                                     });
                }

                if (sceneWindow->isVisible()) {
                    QTimer::singleShot(0, visualAuditRunner.data(), &VisualAuditRunner::start);
                    return;
                }

                if (remainingAttempts <= 0) {
                    std::fprintf(stderr,
                                 "VISUAL_AUDIT_INFO scene-window-not-visible key=%s\n",
                                 auditSceneKey.toUtf8().constData());
                    QCoreApplication::exit(1);
                    return;
                }

                QTimer::singleShot(200,
                                   sceneWindow,
                                   [remainingAttempts, &sceneAuditStarter]() {
                                       sceneAuditStarter(remainingAttempts - 1);
                                   });
            };

            const auto queueSceneAudit = [auditSceneKey, rootObject, &sceneAuditStarter]() {
                QMetaObject::invokeMethod(rootObject,
                                          "openSceneWindow",
                                          Q_ARG(QVariant, auditSceneKey));
                QTimer::singleShot(240,
                                   rootObject,
                                   [&sceneAuditStarter]() {
                                       sceneAuditStarter(20);
                                   });
            };

            QObject::connect(mainWindow,
                             &QQuickWindow::visibleChanged,
                             mainWindow,
                             [mainWindow, queueSceneAudit]() {
                                 std::fprintf(stderr,
                                              "VISUAL_AUDIT_INFO visibleChanged visible=%d\n",
                                              mainWindow->isVisible() ? 1 : 0);
                                 if (mainWindow->isVisible()) {
                                     queueSceneAudit();
                                 }
                             });

            if (mainWindow->isVisible()) {
                queueSceneAudit();
            }
        }
    } else if (auto *mainWindow = qobject_cast<QQuickWindow *>(rootObject);
               mainWindow && wantsAuxiliaryWindows()) {
        QObject::connect(mainWindow,
                         &QQuickWindow::visibleChanged,
                         mainWindow,
                         [rootObject, mainWindow]() {
                             if (mainWindow->isVisible()) {
                                 scheduleRequestedAuxiliaryWindows(rootObject);
                             }
                         });

        if (mainWindow->isVisible()) {
            scheduleRequestedAuxiliaryWindows(rootObject);
        }
    } else {
        scheduleRequestedAuxiliaryWindows(rootObject);
    }

    return app.exec();
}
