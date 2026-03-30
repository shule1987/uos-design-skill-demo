import QtQuick
import QtQuick.Layouts
import SkillDemo 1.0

GridLayout {
    id: root

    property int minColumnWidth: Theme.cardMinWidth
    property int maxColumns: 4
    property int minColumns: 1
    property int horizontalGap: Theme.cardGridGap
    property int verticalGap: horizontalGap
    property bool equalizeNearbyHeights: true
    property real nearbyHeightThresholdRatio: Theme.nearbyCardHeightThresholdRatio

    Layout.minimumWidth: 0

    function isLayoutCandidate(item) {
        return item
            && item !== root
            && item.visible !== false
            && typeof item.implicitHeight === "number"
            && typeof item.mapToItem === "function"
            && typeof item.itemAt !== "function"
    }

    function itemSpan(item) {
        const rawSpan = item && item.Layout && item.Layout.columnSpan !== undefined ? Number(item.Layout.columnSpan) : 1
        return Math.max(1, Math.min(columns, Math.round(isFinite(rawSpan) ? rawSpan : 1)))
    }

    function baseItemHeight(item) {
        const height = Number(item ? item.implicitHeight : 0)
        return isFinite(height) ? Math.max(0, height) : 0
    }

    function layoutItems() {
        const items = []
        for (let i = 0; i < children.length; ++i) {
            const child = children[i]
            if (isLayoutCandidate(child))
                items.push(child)
        }
        return items
    }

    function layoutRows() {
        const rows = []
        const items = layoutItems()
        let currentRow = []
        let occupiedColumns = 0

        for (let i = 0; i < items.length; ++i) {
            const item = items[i]
            const span = itemSpan(item)
            if (currentRow.length > 0 && occupiedColumns + span > columns) {
                rows.push(currentRow)
                currentRow = []
                occupiedColumns = 0
            }

            currentRow.push(item)
            occupiedColumns += span

            if (occupiedColumns >= columns) {
                rows.push(currentRow)
                currentRow = []
                occupiedColumns = 0
            }
        }

        if (currentRow.length > 0)
            rows.push(currentRow)

        return rows
    }

    function equalizedHeightForItem(item) {
        if (!equalizeNearbyHeights || columns < 2 || !item || item.visible === false || itemSpan(item) > 1)
            return -1

        const rows = layoutRows()
        for (let rowIndex = 0; rowIndex < rows.length; ++rowIndex) {
            const rowItems = rows[rowIndex]
            let clusterItems = []
            let clusterHeight = 0

            for (let itemIndex = 0; itemIndex < rowItems.length; ++itemIndex) {
                const rowItem = rowItems[itemIndex]
                const span = itemSpan(rowItem)
                const itemHeight = baseItemHeight(rowItem)

                if (span > 1) {
                    if (clusterItems.indexOf(item) !== -1)
                        return clusterItems.length > 1 ? clusterHeight : -1
                    clusterItems = []
                    clusterHeight = 0
                    if (rowItem === item)
                        return -1
                    continue
                }

                if (clusterItems.length === 0) {
                    clusterItems = [rowItem]
                    clusterHeight = itemHeight
                    continue
                }

                if (Theme.shouldEqualizeCardPair(2, clusterHeight, itemHeight, nearbyHeightThresholdRatio)) {
                    clusterItems.push(rowItem)
                    clusterHeight = Math.max(clusterHeight, itemHeight)
                    continue
                }

                if (clusterItems.indexOf(item) !== -1)
                    return clusterItems.length > 1 ? clusterHeight : -1

                clusterItems = [rowItem]
                clusterHeight = itemHeight
            }

            if (clusterItems.indexOf(item) !== -1)
                return clusterItems.length > 1 ? clusterHeight : -1
        }

        return -1
    }

    columns: Theme.gridColumns(width, minColumnWidth, maxColumns, horizontalGap, minColumns)
    columnSpacing: horizontalGap
    rowSpacing: verticalGap
}
