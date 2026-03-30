pragma Singleton

import QtQuick
import org.deepin.dtk 1.0 as D

QtObject {
    id: theme

    property string mode: "system"

    readonly property bool dark: mode === "dark" || (mode === "system" && Qt.styleHints.colorScheme === Qt.ColorScheme.Dark)
    readonly property string fontSans: Qt.application.font.family
    readonly property string fontMono: "monospace"

    readonly property int pagePadding: 30
    readonly property int sectionGap: 20
    readonly property int contentGap: 16
    readonly property int spacingXs: 6
    readonly property int spacingSm: 8
    readonly property int spacingMd: 12
    readonly property int spacingLg: 16
    readonly property int spacingXl: 20
    readonly property int contentMaxWidth: 1040
    readonly property int controlColumnWide: 220
    readonly property int controlColumnMedium: 180
    readonly property int controlColumnNarrow: 120
    readonly property int cardPadding: 20
    readonly property int cardInnerGap: 14
    readonly property int cardSectionGap: 16
    readonly property int cardGridGap: 16
    readonly property int cardMinWidth: 280
    readonly property int metricTileMinWidth: 220
    readonly property int sceneCardMinWidth: 300
    readonly property int radiusSm: 10
    readonly property int radiusMd: 14
    readonly property int radiusLg: 18
    readonly property int fontCaption: 12
    readonly property int fontLabel: 13
    readonly property int fontBody: 14
    readonly property int fontTitle: 18
    readonly property int fontHeading: 30
    readonly property int fontWeightNormal: Font.Normal
    readonly property int fontWeightMedium: Font.Medium
    readonly property int fontWeightSemiBold: Font.DemiBold

    readonly property color fallbackAccent: dark ? "#1D56C6" : "#3678E6"
    readonly property color systemAccent: D.DTK.palette.highlight.a > 0 ? D.DTK.palette.highlight : fallbackAccent
    readonly property color accentPresetOcean: fallbackAccent
    readonly property color accentPresetJade: dark ? "#3AA08A" : "#2D907A"
    readonly property color accentPresetAmber: dark ? "#D79A39" : "#C58529"
    readonly property color accentPresetBerry: dark ? "#B96FCA" : "#A55DB7"
    property string accentPresetKey: "system"
    property color accentOverride: accentPresetOcean
    readonly property bool accentUsesSystem: accentPresetKey === "system"
    readonly property color activeAccent: accentUsesSystem ? systemAccent : accentOverride
    readonly property color accentBackground: activeAccent
    readonly property color accentForeground: dark ? Qt.lighter(accentBackground, 1.18) : Qt.darker(accentBackground, 1.12)
    readonly property color accentSurface: mixColors(bg, accentBackground, dark ? 0.26 : 0.14)
    readonly property color accentSurfaceStrong: mixColors(bg, accentBackground, dark ? 0.40 : 0.24)
    readonly property color accentOutline: mixColors(borderStrong, accentBackground, dark ? 0.54 : 0.46)
    readonly property color onAccent: "#FFFFFF"

    readonly property color bg: dark ? "#181818" : "#F8F8F8"
    readonly property color cardBg: Qt.lighter(bg, 1.20)
    readonly property color cardBgHover: dark ? Qt.lighter(cardBg, 1.06) : Qt.darker(cardBg, 1.03)
    readonly property color bgPanel: dark ? Qt.rgba(16 / 255, 16 / 255, 16 / 255, 0.80) : Qt.rgba(1, 1, 1, 0.80)
    readonly property color bgToolbar: bg
    readonly property color panelBg: dark ? Qt.rgba(24 / 255, 24 / 255, 24 / 255, 0.70) : Qt.rgba(240 / 255, 240 / 255, 240 / 255, 0.70)
    readonly property color popupBg: dark ? Qt.rgba(24 / 255, 24 / 255, 24 / 255, 0.80) : Qt.rgba(238 / 255, 238 / 255, 238 / 255, 0.80)
    readonly property color surface: dark ? Qt.rgba(1, 1, 1, 0.06) : Qt.rgba(0, 0, 0, 0.06)
    readonly property color surfaceHover: dark ? Qt.rgba(1, 1, 1, 0.10) : Qt.rgba(0, 0, 0, 0.10)
    readonly property color surfaceActive: dark ? Qt.rgba(1, 1, 1, 0.14) : Qt.rgba(0, 0, 0, 0.12)
    readonly property color surfaceSubtle: dark ? Qt.rgba(1, 1, 1, 0.04) : Qt.rgba(0, 0, 0, 0.03)
    readonly property color surfaceElevated: dark ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(0, 0, 0, 0.05)
    readonly property color codeBg: dark ? Qt.rgba(1, 1, 1, 0.05) : Qt.rgba(0, 0, 0, 0.035)

    readonly property color border: dark ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(0, 0, 0, 0.08)
    readonly property color borderStrong: dark ? Qt.rgba(1, 1, 1, 0.14) : Qt.rgba(0, 0, 0, 0.14)
    readonly property color divider: dark ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(0, 0, 0, 0.08)

    readonly property color fgNormal: dark ? Qt.rgba(1, 1, 1, 0.70) : Qt.rgba(0, 0, 0, 0.70)
    readonly property color fgStrong: dark ? Qt.rgba(1, 1, 1, 1.00) : Qt.rgba(0, 0, 0, 1.00)
    readonly property color textPrimary: fgNormal
    readonly property color textStrong: fgStrong
    readonly property color textSecondary: dark ? "#9C9CA2" : "#767676"
    readonly property color textMuted: dark ? "#727278" : "#A1A1A6"
    readonly property color textDisabled: dark ? "#5C5C61" : "#C2C2C7"

    readonly property color iconNormal: textPrimary
    readonly property color iconStrong: textStrong
    readonly property color iconAccent: accentForeground

    readonly property color success: dark ? "#00C853" : "#4CAF7D"
    readonly property color successSoft: dark ? "#153727" : "#E6F6EE"
    readonly property color warning: dark ? "#FF9800" : "#F0A050"
    readonly property color warningSoft: dark ? "#3A2A14" : "#FFF1DE"
    readonly property color danger: dark ? "#F44336" : "#E05555"
    readonly property color dangerSoft: dark ? "#421E1E" : "#FCE9E9"
    readonly property color info: dark ? "#5DA7FF" : "#377DFF"
    readonly property color infoSoft: dark ? "#172D4A" : "#E7F0FF"
    readonly property color neutralSoft: dark ? "#25252A" : "#ECECEF"

    readonly property color sidebarBlurBlend: dark ? Qt.rgba(16 / 255, 16 / 255, 16 / 255, 0.8) : Qt.rgba(1, 1, 1, 0.8)
    readonly property color sidebarBlurFallback: dark ? "#101010" : "#FFFFFF"
    readonly property real headerToolbarOverlayLightOpacity: 0.7
    readonly property real headerToolbarOverlayDarkCardOpacity: 0.6
    readonly property real headerToolbarOverlayDarkDenseOpacity: 0.8
    readonly property color headerBlurFallback: dark ? "#181818" : "#F8F8F8"
    readonly property color sidebarSelectedFill: accentBackground
    readonly property color sidebarSelectedForeground: onAccent
    readonly property color selectionFill: sidebarSelectedFill
    readonly property color accentShadow: toneWithAlpha(accentBackground, dark ? 0.18 : 0.14)
    readonly property color chartGrid: dark ? Qt.rgba(1, 1, 1, 0.12) : Qt.rgba(0, 0, 0, 0.08)
    readonly property real structuralThumbnailToneMix: dark ? 0.52 : 0.64
    readonly property real structuralThumbnailAlphaScale: dark ? 0.62 : 0.52
    readonly property real structuralThumbnailVeilOpacity: dark ? 0.16 : 0.08

    readonly property int headerContentUnderlapInset: 6
    readonly property real nearbyCardHeightThresholdRatio: 0.40

    function toneWithAlpha(tone, alpha) {
        return Qt.rgba(tone.r, tone.g, tone.b, alpha)
    }

    function withAlpha(color, alpha) {
        return toneWithAlpha(color, alpha)
    }

    function clamp(value, minValue, maxValue) {
        return Math.max(minValue, Math.min(maxValue, Number(value)))
    }

    function mixColors(fromColor, toColor, ratio) {
        const t = clamp(ratio, 0, 1)
        const inverse = 1 - t
        return Qt.rgba(
            fromColor.r * inverse + toColor.r * t,
            fromColor.g * inverse + toColor.g * t,
            fromColor.b * inverse + toColor.b * t,
            fromColor.a * inverse + toColor.a * t)
    }

    function structuralThumbnailTone(tone) {
        return mixColors(tone, bg, structuralThumbnailToneMix)
    }

    function structuralThumbnailFill(tone, alpha) {
        return toneWithAlpha(structuralThumbnailTone(tone), clamp(Number(alpha) * structuralThumbnailAlphaScale, 0, 1))
    }

    function useSystemAccent() {
        accentPresetKey = "system"
    }

    function setAccentOverride(presetKey, tone) {
        accentPresetKey = presetKey && String(presetKey).length > 0 ? String(presetKey) : "custom"
        accentOverride = tone
    }

    function shouldEqualizeCardPair(columns, firstHeight, secondHeight, thresholdRatio) {
        const safeColumns = Math.max(1, Number(columns))
        if (safeColumns < 2)
            return false

        const first = Math.max(0, Number(firstHeight))
        const second = Math.max(0, Number(secondHeight))
        const maxHeight = Math.max(first, second)
        if (maxHeight <= 0)
            return false

        const ratio = thresholdRatio === undefined ? nearbyCardHeightThresholdRatio : clamp(Number(thresholdRatio), 0, 1)
        return (maxHeight - Math.min(first, second)) / maxHeight <= ratio
    }

    function equalizedCardPairHeight(columns, firstHeight, secondHeight, thresholdRatio) {
        return shouldEqualizeCardPair(columns, firstHeight, secondHeight, thresholdRatio)
            ? Math.max(Number(firstHeight), Number(secondHeight))
            : -1
    }

    function gridColumns(availableWidth, minTrackWidth, maxColumns, gap, minColumns) {
        const safeWidth = Math.max(0, Number(availableWidth))
        const safeTrack = Math.max(1, Number(minTrackWidth))
        const safeGap = gap === undefined ? contentGap : Math.max(0, Number(gap))
        const safeMaxColumns = maxColumns === undefined ? 4 : Math.max(1, Number(maxColumns))
        const safeMinColumns = minColumns === undefined ? 1 : Math.max(1, Number(minColumns))
        const fittedColumns = Math.max(1, Math.floor((safeWidth + safeGap) / (safeTrack + safeGap)))
        return Math.max(safeMinColumns, Math.min(safeMaxColumns, fittedColumns))
    }

    function badgeBackground(tone) {
        if (tone === "positive")
            return successSoft
        if (tone === "warning")
            return warningSoft
        if (tone === "danger")
            return dangerSoft
        if (tone === "info")
            return infoSoft
        return neutralSoft
    }

    function badgeForeground(tone) {
        if (tone === "positive")
            return success
        if (tone === "warning")
            return warning
        if (tone === "danger")
            return danger
        if (tone === "info")
            return info
        return textSecondary
    }
}
