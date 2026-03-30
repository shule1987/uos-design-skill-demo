#pragma once

#include <QObject>
#include <QVariantList>

class DesktopDemoBridge : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool systemNotificationAvailable READ systemNotificationAvailable CONSTANT)
    Q_PROPERTY(QVariantList systemAccentPalette READ systemAccentPalette NOTIFY systemAccentPaletteChanged)
    Q_PROPERTY(QString currentSystemAccentKey READ currentSystemAccentKey NOTIFY currentSystemAccentKeyChanged)

public:
    explicit DesktopDemoBridge(QObject *parent = nullptr);

    bool systemNotificationAvailable() const;
    QVariantList systemAccentPalette() const;
    QString currentSystemAccentKey() const;

    Q_INVOKABLE bool showSystemNotification(const QString &title,
                                            const QString &body,
                                            const QString &iconName = QStringLiteral("dialog-information"));
    Q_INVOKABLE void reloadSystemAccentPalette();

signals:
    void systemNotificationFailed(const QString &reason);
    void systemAccentPaletteChanged();
    void currentSystemAccentKeyChanged();

private:
    void loadSystemAccentPalette();

    QVariantList m_systemAccentPalette;
    QString m_currentSystemAccentKey;
};
