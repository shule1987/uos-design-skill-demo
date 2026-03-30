#include "DesktopDemoBridge.h"

#include <QColor>
#include <QProcess>
#include <QRegularExpression>
#include <QStandardPaths>
#include <QStringList>
#include <QVariantMap>

namespace {

QString runAndRead(const QString &program, const QStringList &arguments, int timeoutMs = 2000)
{
    const QString executable = QStandardPaths::findExecutable(program);
    if (executable.isEmpty())
        return QString();

    QProcess process;
    process.start(executable, arguments);
    if (!process.waitForStarted(500))
        return QString();
    if (!process.waitForFinished(timeoutMs)) {
        process.kill();
        process.waitForFinished(250);
        return QString();
    }

    return QString::fromUtf8(process.readAllStandardOutput()).trimmed();
}

QString normalizeQuotedValue(QString value)
{
    value = value.trimmed();
    if ((value.startsWith('\'') && value.endsWith('\'')) || (value.startsWith('"') && value.endsWith('"')))
        value = value.mid(1, value.size() - 2);
    return value.trimmed();
}

QStringList defaultAccentKeys()
{
    return {
        QStringLiteral("blue"),
        QStringLiteral("teal"),
        QStringLiteral("green"),
        QStringLiteral("yellow"),
        QStringLiteral("orange"),
        QStringLiteral("red"),
        QStringLiteral("pink"),
        QStringLiteral("purple"),
        QStringLiteral("slate")
    };
}

QStringList systemAccentKeys()
{
    const QString output = runAndRead(QStringLiteral("gsettings"),
                                      {
                                          QStringLiteral("range"),
                                          QStringLiteral("org.gnome.desktop.interface"),
                                          QStringLiteral("accent-color")
                                      });

    QStringList keys;
    const QStringList lines = output.split('\n', Qt::SkipEmptyParts);
    for (int i = 1; i < lines.size(); ++i) {
        const QString key = normalizeQuotedValue(lines.at(i));
        if (!key.isEmpty())
            keys.append(key);
    }

    if (keys.isEmpty())
        keys = defaultAccentKeys();
    return keys;
}

QString currentSystemAccentKeyValue()
{
    return normalizeQuotedValue(runAndRead(QStringLiteral("gsettings"),
                                          {
                                              QStringLiteral("get"),
                                              QStringLiteral("org.gnome.desktop.interface"),
                                              QStringLiteral("accent-color")
                                          }));
}

QString currentSystemAccentHexValue()
{
    const QString value = runAndRead(
        QStringLiteral("qdbus"),
        {
            QStringLiteral("org.deepin.dde.Appearance1"),
            QStringLiteral("/org/deepin/dde/Appearance1"),
            QStringLiteral("org.freedesktop.DBus.Properties.Get"),
            QStringLiteral("org.deepin.dde.Appearance1"),
            QStringLiteral("QtActiveColor")
        });

    QRegularExpression match(QStringLiteral("(#(?:[0-9A-Fa-f]{6}|[0-9A-Fa-f]{8}))"));
    const QRegularExpressionMatch result = match.match(value);
    if (!result.hasMatch())
        return QString();

    return result.captured(1).toUpper();
}

QString accentHexForKey(const QString &key)
{
    const QString normalized = key.trimmed().toLower();
    if (normalized == QStringLiteral("blue"))
        return QStringLiteral("#3584E4");
    if (normalized == QStringLiteral("teal"))
        return QStringLiteral("#2190A4");
    if (normalized == QStringLiteral("green"))
        return QStringLiteral("#3A944A");
    if (normalized == QStringLiteral("yellow"))
        return QStringLiteral("#C88800");
    if (normalized == QStringLiteral("orange"))
        return QStringLiteral("#ED5B00");
    if (normalized == QStringLiteral("red"))
        return QStringLiteral("#E62D42");
    if (normalized == QStringLiteral("pink"))
        return QStringLiteral("#D56199");
    if (normalized == QStringLiteral("purple"))
        return QStringLiteral("#9141AC");
    if (normalized == QStringLiteral("slate"))
        return QStringLiteral("#6F8396");
    return QString();
}

QString accentLabelForKey(const QString &key)
{
    const QString normalized = key.trimmed().toLower();
    if (normalized == QStringLiteral("blue"))
        return QObject::tr("蓝");
    if (normalized == QStringLiteral("teal"))
        return QObject::tr("青");
    if (normalized == QStringLiteral("green"))
        return QObject::tr("绿");
    if (normalized == QStringLiteral("yellow"))
        return QObject::tr("黄");
    if (normalized == QStringLiteral("orange"))
        return QObject::tr("橙");
    if (normalized == QStringLiteral("red"))
        return QObject::tr("红");
    if (normalized == QStringLiteral("pink"))
        return QObject::tr("粉");
    if (normalized == QStringLiteral("purple"))
        return QObject::tr("紫");
    if (normalized == QStringLiteral("slate"))
        return QObject::tr("灰蓝");
    return key;
}

} // namespace

DesktopDemoBridge::DesktopDemoBridge(QObject *parent)
    : QObject(parent)
{
    loadSystemAccentPalette();
}

bool DesktopDemoBridge::systemNotificationAvailable() const
{
    return !QStandardPaths::findExecutable(QStringLiteral("notify-send")).isEmpty();
}

QVariantList DesktopDemoBridge::systemAccentPalette() const
{
    return m_systemAccentPalette;
}

QString DesktopDemoBridge::currentSystemAccentKey() const
{
    return m_currentSystemAccentKey;
}

bool DesktopDemoBridge::showSystemNotification(const QString &title,
                                               const QString &body,
                                               const QString &iconName)
{
    const QString program = QStandardPaths::findExecutable(QStringLiteral("notify-send"));
    if (program.isEmpty()) {
        emit systemNotificationFailed(tr("notify-send is not available on this system."));
        return false;
    }

    QStringList arguments;
    arguments << QStringLiteral("--app-name=UOS Design Skill Demo");
    if (!iconName.trimmed().isEmpty())
        arguments << QStringLiteral("--icon=%1").arg(iconName.trimmed());
    arguments << title.trimmed() << body.trimmed();

    const bool started = QProcess::startDetached(program, arguments);
    if (!started)
        emit systemNotificationFailed(tr("Failed to launch notify-send."));

    return started;
}

void DesktopDemoBridge::reloadSystemAccentPalette()
{
    loadSystemAccentPalette();
}

void DesktopDemoBridge::loadSystemAccentPalette()
{
    const QString previousKey = m_currentSystemAccentKey;
    const QVariantList previousPalette = m_systemAccentPalette;

    const QString currentKey = currentSystemAccentKeyValue();
    const QString currentHex = currentSystemAccentHexValue();
    const QStringList keys = systemAccentKeys();

    QVariantList palette;
    for (const QString &key : keys) {
        QString swatchHex = accentHexForKey(key);
        if (!currentHex.isEmpty() && key == currentKey && QColor::isValidColorName(currentHex))
            swatchHex = currentHex;
        if (!QColor::isValidColorName(swatchHex))
            continue;

        QVariantMap entry;
        entry.insert(QStringLiteral("key"), key);
        entry.insert(QStringLiteral("label"), accentLabelForKey(key));
        entry.insert(QStringLiteral("swatch"), QColor(swatchHex));
        entry.insert(QStringLiteral("hex"), swatchHex.toUpper());
        palette.append(entry);
    }

    m_currentSystemAccentKey = currentKey;
    m_systemAccentPalette = palette;

    if (m_currentSystemAccentKey != previousKey)
        emit currentSystemAccentKeyChanged();
    if (m_systemAccentPalette != previousPalette)
        emit systemAccentPaletteChanged();
}
