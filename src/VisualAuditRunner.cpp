#include "VisualAuditRunner.h"

#include <QCoreApplication>
#include <QMetaProperty>
#include <QQuickItem>
#include <QQuickWindow>
#include <QTimer>
#include <QVariant>

#include <algorithm>
#include <cstdio>
#include <functional>

namespace {

constexpr qreal kGeometryTolerance = 2.0;
constexpr qreal kOverlapTolerance = 4.0;
constexpr qreal kCardHeightThresholdRatio = 0.4;
constexpr qreal kMinimumVisibleExtent = 4.0;

enum class AuditHostKind {
    None,
    Surface,
    Viewport
};

struct AuditHost {
    QQuickItem *item = nullptr;
    AuditHostKind kind = AuditHostKind::None;
};

QString simplifiedTypeName(const QObject *object)
{
    if (!object) {
        return QStringLiteral("Unknown");
    }

    QString name = QString::fromLatin1(object->metaObject()->className());
    const int qmlTypeMarker = name.indexOf(QStringLiteral("_QMLTYPE_"));
    if (qmlTypeMarker >= 0) {
        name.truncate(qmlTypeMarker);
    }

    const int qmlMarker = name.indexOf(QStringLiteral("_QML_"));
    if (qmlMarker >= 0) {
        name.truncate(qmlMarker);
    }

    return name;
}

QString describeItem(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    if (!item || item->objectName().trimmed().isEmpty()) {
        return typeName;
    }

    return QStringLiteral("%1{%2}").arg(typeName, item->objectName().trimmed());
}

bool hasProperty(const QObject *object, const char *name)
{
    return object && object->metaObject()->indexOfProperty(name) >= 0;
}

bool isVisibleItem(const QQuickItem *item)
{
    return item
        && item->isVisible()
        && item->opacity() > 0.01
        && item->width() > 0.5
        && item->height() > 0.5;
}

bool isTinyVisual(const QRectF &rect)
{
    return rect.width() <= 2.0 || rect.height() <= 2.0;
}

bool isLayoutContainer(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("RowLayout"))
        || typeName.contains(QStringLiteral("ColumnLayout"))
        || typeName.contains(QStringLiteral("GridLayout"))
        || typeName == QStringLiteral("QQuickRow")
        || typeName == QStringLiteral("QQuickColumn")
        || typeName == QStringLiteral("QQuickGrid")
        || typeName == QStringLiteral("QQuickFlow")
        || typeName == QStringLiteral("ResponsiveCardGrid");
}

bool isHorizontalLayoutContainer(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("RowLayout"))
        || typeName.contains(QStringLiteral("GridLayout"))
        || typeName == QStringLiteral("QQuickRow")
        || typeName == QStringLiteral("QQuickGrid")
        || typeName == QStringLiteral("QQuickFlow")
        || typeName.contains(QStringLiteral("Flow"));
}

bool isTextVisual(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("Text"))
        || (hasProperty(item, "text") && (hasProperty(item, "paintedWidth") || hasProperty(item, "contentWidth")));
}

bool isButtonVisual(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("Button"));
}

bool isBadgeVisual(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("Badge"));
}

bool isTextOrButtonVisual(const QQuickItem *item)
{
    return isTextVisual(item) || isButtonVisual(item) || isBadgeVisual(item);
}

bool isCardLikeItem(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("Card"))
        || typeName == QStringLiteral("MetricTile")
        || typeName == QStringLiteral("ColorTokenChip");
}

bool isPreviewLikeItem(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("Preview"))
        || typeName.contains(QStringLiteral("Thumbnail"));
}

bool isViewportLikeItem(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("Flickable"))
        || typeName.contains(QStringLiteral("ScrollView"))
        || typeName.contains(QStringLiteral("ListView"))
        || typeName.contains(QStringLiteral("GridView"))
        || typeName.contains(QStringLiteral("TableView"));
}

bool isAuxiliaryAuditItem(const QQuickItem *item)
{
    const QString typeName = simplifiedTypeName(item);
    return typeName.contains(QStringLiteral("MouseArea"))
        || typeName.contains(QStringLiteral("HoverHandler"))
        || typeName.contains(QStringLiteral("TapHandler"))
        || typeName.contains(QStringLiteral("PointHandler"))
        || typeName.contains(QStringLiteral("WheelHandler"))
        || typeName.contains(QStringLiteral("DragHandler"))
        || typeName.contains(QStringLiteral("Loader"))
        || typeName.contains(QStringLiteral("Repeater"))
        || typeName.contains(QStringLiteral("ScrollBar"))
        || typeName.contains(QStringLiteral("ScrollIndicator"));
}

bool isAuditVisualItem(const QQuickItem *item)
{
    if (!item || isAuxiliaryAuditItem(item) || isLayoutContainer(item) || isTextVisual(item)) {
        return false;
    }

    if (isButtonVisual(item) || isPreviewLikeItem(item)) {
        return true;
    }

    const QString typeName = simplifiedTypeName(item);
    return isBadgeVisual(item);
}

bool isFillParentOverlay(const QQuickItem *item, const QQuickItem *parent)
{
    if (!item || !parent) {
        return false;
    }

    const QRectF rect = item->mapRectToItem(const_cast<QQuickItem *>(parent),
                                            QRectF(0.0, 0.0, item->width(), item->height()));
    return qAbs(rect.x()) <= kGeometryTolerance
        && qAbs(rect.y()) <= kGeometryTolerance
        && qAbs(rect.width() - parent->width()) <= kGeometryTolerance
        && qAbs(rect.height() - parent->height()) <= kGeometryTolerance;
}

bool shouldSkipForOverflow(const QQuickItem *item, const QQuickItem *parent)
{
    if (!item || !parent) {
        return true;
    }

    const QString typeName = simplifiedTypeName(item);
    if (typeName.contains(QStringLiteral("MouseArea"))
        || typeName.contains(QStringLiteral("HoverHandler"))
        || typeName.contains(QStringLiteral("TapHandler")))
    {
        return true;
    }

    const QRectF rect = item->mapRectToItem(const_cast<QQuickItem *>(parent),
                                            QRectF(0.0, 0.0, item->width(), item->height()));
    if (isTinyVisual(rect)) {
        return true;
    }

    if (isFillParentOverlay(item, parent)) {
        return true;
    }

    if (typeName == QStringLiteral("QQuickRectangle") && hasProperty(item, "color")) {
        const QColor color = item->property("color").value<QColor>();
        if (color.isValid() && color.alpha() == 0) {
            return true;
        }
    }

    return false;
}

QRectF mapItemRectTo(const QQuickItem *item, const QQuickItem *target)
{
    if (!item || !target) {
        return QRectF();
    }

    return const_cast<QQuickItem *>(item)->mapRectToItem(const_cast<QQuickItem *>(target),
                                                         QRectF(0.0, 0.0, item->width(), item->height()));
}

bool intersectsViewport(const QQuickItem *item, const QQuickItem *viewportRoot)
{
    if (!item || !viewportRoot) {
        return false;
    }

    const QRectF itemRect = mapItemRectTo(item, viewportRoot);
    const QRectF viewportRect(0.0, 0.0, viewportRoot->width(), viewportRoot->height());
    const QRectF visibleRect = itemRect.intersected(viewportRect);
    return visibleRect.width() >= kMinimumVisibleExtent && visibleRect.height() >= kMinimumVisibleExtent;
}

AuditHost findAuditHost(QQuickItem *item, QQuickItem *viewportRoot)
{
    for (QQuickItem *ancestor = item ? item->parentItem() : nullptr;
         ancestor;
         ancestor = ancestor->parentItem())
    {
        if (!isVisibleItem(ancestor)) {
            continue;
        }

        if (isCardLikeItem(ancestor) || isPreviewLikeItem(ancestor)) {
            return AuditHost{ancestor, AuditHostKind::Surface};
        }
    }

    for (QQuickItem *ancestor = item ? item->parentItem() : nullptr;
         ancestor;
         ancestor = ancestor->parentItem())
    {
        if (!isVisibleItem(ancestor)) {
            continue;
        }

        if (ancestor->clip() && isViewportLikeItem(ancestor)) {
            return AuditHost{ancestor, AuditHostKind::Viewport};
        }
    }

    if (viewportRoot) {
        return AuditHost{viewportRoot, AuditHostKind::Viewport};
    }

    return AuditHost{};
}

QList<QQuickItem *> visibleChildItems(QQuickItem *parent)
{
    QList<QQuickItem *> items;
    if (!parent) {
        return items;
    }

    const QList<QQuickItem *> children = parent->childItems();
    for (QQuickItem *child : children) {
        if (isVisibleItem(child)) {
            items.append(child);
        }
    }

    return items;
}

QString geometryString(const QRectF &rect)
{
    return QStringLiteral("x=%1 y=%2 w=%3 h=%4")
        .arg(qRound(rect.x()))
        .arg(qRound(rect.y()))
        .arg(qRound(rect.width()))
        .arg(qRound(rect.height()));
}

} // namespace

VisualAuditRunner::VisualAuditRunner(QQuickWindow *window, QObject *rootObject, QObject *parent)
    : QObject(parent)
    , m_window(window)
    , m_rootObject(rootObject)
{
}

void VisualAuditRunner::start()
{
    if (m_started) {
        return;
    }

    m_started = true;
    std::fprintf(stderr, "VISUAL_AUDIT_INFO start\n");
    prepareScenarios();
    runNextScenario();
}

void VisualAuditRunner::prepareScenarios()
{
    m_scenarios.clear();

    if (!m_window || !m_rootObject) {
        return;
    }

    m_rootObject->setProperty("startupShowcaseNoticePending", false);

    QVariantList navigationItems = m_rootObject->property("navigationItems").toList();
    if (navigationItems.isEmpty()) {
        navigationItems.append(QVariantMap{{QStringLiteral("title"), QStringLiteral("Main")}});
    }

    QList<int> widths;
    QSet<int> uniqueWidths;
    const QString widthSpec = qEnvironmentVariable("UOS_DESIGN_VISUAL_AUDIT_WIDTHS").trimmed();
    const QStringList widthTokens = widthSpec.isEmpty()
        ? QStringList{
            QStringLiteral("1280"),
            QStringLiteral("1100"),
            QStringLiteral("1040"),
            QStringLiteral("960"),
            QStringLiteral("880"),
            QStringLiteral("760")}
        : widthSpec.split(',', Qt::SkipEmptyParts);
    const int minimumWidth = qMax(1, m_window->minimumWidth());

    for (const QString &token : widthTokens) {
        bool ok = false;
        const int width = qMax(minimumWidth, token.trimmed().toInt(&ok));
        if (ok && width > 0 && !uniqueWidths.contains(width)) {
            uniqueWidths.insert(width);
            widths.append(width);
        }
    }

    if (widths.isEmpty()) {
        widths.append(qMax(minimumWidth, m_window->width()));
    }

    const int baseHeight = qMax(760, m_window->height());
    for (int navigationIndex = 0; navigationIndex < navigationItems.size(); ++navigationIndex) {
        for (int width : widths) {
            m_scenarios.append(Scenario{navigationIndex, width, baseHeight});
        }
    }
}

void VisualAuditRunner::runNextScenario()
{
    if (!m_window || !m_rootObject) {
        std::fprintf(stderr, "VISUAL_AUDIT_INFO finished missing-window\n");
        emit finished(1);
        return;
    }

    if (m_nextScenarioIndex >= m_scenarios.size()) {
        std::fprintf(stderr, "VISUAL_AUDIT_INFO finished findings=%d\n", m_findings.size());
        for (const QString &finding : std::as_const(m_findings)) {
            std::fprintf(stderr, "%s\n", finding.toUtf8().constData());
        }
        emit finished(m_findings.isEmpty() ? 0 : 1);
        return;
    }

    const Scenario scenario = m_scenarios.at(m_nextScenarioIndex++);
    m_rootObject->setProperty("currentNavIndex", scenario.navigationIndex);
    m_window->resize(scenario.width, scenario.height);
    m_window->setWidth(scenario.width);
    m_window->setHeight(scenario.height);
    m_pageName = currentPageName();
    m_pageWidth = scenario.width;
    std::fprintf(stderr,
                 "VISUAL_AUDIT_INFO scenario page=%s width=%d\n",
                 m_pageName.toUtf8().constData(),
                 m_pageWidth);

    QCoreApplication::processEvents();
    m_pageWidth = m_window->width();
    QTimer::singleShot(160, this, &VisualAuditRunner::auditCurrentScenario);
}

QString VisualAuditRunner::currentPageName() const
{
    if (!m_rootObject) {
        return QStringLiteral("Main");
    }

    const int index = m_rootObject->property("currentNavIndex").toInt();
    const QVariantList items = m_rootObject->property("navigationItems").toList();
    if (index >= 0 && index < items.size()) {
        const QVariantMap map = items.at(index).toMap();
        const QString title = map.value(QStringLiteral("title")).toString().trimmed();
        if (!title.isEmpty()) {
            return title;
        }
    }

    const QString sceneTitle = m_rootObject->property("sceneTitle").toString().trimmed();
    if (!sceneTitle.isEmpty()) {
        return sceneTitle;
    }

    const QString windowTitle = m_window ? m_window->title().trimmed() : QString();
    if (!windowTitle.isEmpty()) {
        return windowTitle;
    }

    return QStringLiteral("Main");
}

void VisualAuditRunner::auditCurrentScenario()
{
    if (!m_window || !m_window->contentItem()) {
        emit finished(1);
        return;
    }

    QQuickItem *rootItem = m_window->contentItem();
    traverseItems(rootItem, [this](QQuickItem *item) {
        collectOverflowFindings(item);
        collectTextFindings(item);
        collectRowOverlapFindings(item);
        collectCardRowFindings(item);
    });

    QCoreApplication::processEvents();
    QTimer::singleShot(0, this, &VisualAuditRunner::runNextScenario);
}

void VisualAuditRunner::collectOverflowFindings(QQuickItem *item)
{
    QQuickItem *viewportRoot = m_window ? m_window->contentItem() : nullptr;
    if (!viewportRoot || !item || !isVisibleItem(item) || !intersectsViewport(item, viewportRoot)) {
        return;
    }

    if (!isHorizontalLayoutContainer(item) && !isAuditVisualItem(item)) {
        return;
    }

    if (isAuditVisualItem(item)
        && item->parentItem()
        && isHorizontalLayoutContainer(item->parentItem())
        && !isPreviewLikeItem(item))
    {
        return;
    }

    const AuditHost host = findAuditHost(item, viewportRoot);
    if (!host.item || host.item == item || shouldSkipForOverflow(item, host.item)) {
        return;
    }

    const QRectF hostBounds(0.0, 0.0, host.item->width(), host.item->height());
    const QRectF itemRect = mapItemRectTo(item, host.item);
    if (isTinyVisual(itemRect)) {
        return;
    }

    const bool horizontalOverflow = itemRect.left() < hostBounds.left() - kGeometryTolerance
        || itemRect.right() > hostBounds.right() + kGeometryTolerance;
    const bool verticalOverflow = itemRect.top() < hostBounds.top() - kGeometryTolerance
        || itemRect.bottom() > hostBounds.bottom() + kGeometryTolerance;

    if (!horizontalOverflow && (!verticalOverflow || host.kind == AuditHostKind::Viewport)) {
        return;
    }

    if (host.kind == AuditHostKind::Viewport && !horizontalOverflow) {
        return;
    }

    recordFinding(QStringLiteral("runtime-host-overflow"),
                  QStringLiteral("page=%1 width=%2 host=%3 item=%4 itemRect=(%5) hostRect=(%6)")
                      .arg(m_pageName)
                      .arg(m_pageWidth)
                      .arg(describeItem(host.item))
                      .arg(describeItem(item))
                      .arg(geometryString(itemRect))
                      .arg(geometryString(hostBounds)));
}

void VisualAuditRunner::collectTextFindings(QQuickItem *item)
{
    QQuickItem *viewportRoot = m_window ? m_window->contentItem() : nullptr;
    if (!viewportRoot || !isTextVisual(item) || !intersectsViewport(item, viewportRoot)) {
        return;
    }

    const AuditHost host = findAuditHost(item, viewportRoot);
    if (!host.item) {
        return;
    }

    const qreal paintedWidth = qMax(item->property("paintedWidth").toReal(),
                                    item->property("contentWidth").toReal());
    const qreal paintedHeight = qMax(item->property("paintedHeight").toReal(),
                                     item->property("contentHeight").toReal());
    if (paintedWidth <= item->width() + kGeometryTolerance || paintedHeight <= 0.0) {
        return;
    }

    qreal paintedX = 0.0;
    const int alignment = item->property("horizontalAlignment").toInt();
    if (alignment & Qt::AlignHCenter) {
        paintedX = (item->width() - paintedWidth) / 2.0;
    } else if (alignment & Qt::AlignRight) {
        paintedX = item->width() - paintedWidth;
    }

    const QRectF paintedRect = item->mapRectToItem(host.item, QRectF(paintedX, 0.0, paintedWidth, paintedHeight));
    const QRectF hostBounds(0.0, 0.0, host.item->width(), host.item->height());
    const bool horizontalOverflow = paintedRect.left() < hostBounds.left() - kGeometryTolerance
        || paintedRect.right() > hostBounds.right() + kGeometryTolerance;
    if (!horizontalOverflow) {
        return;
    }

    recordFinding(QStringLiteral("runtime-horizontal-cutoff"),
                  QStringLiteral("page=%1 width=%2 host=%3 text=%4 paintedRect=(%5) hostRect=(%6)")
                      .arg(m_pageName)
                      .arg(m_pageWidth)
                      .arg(describeItem(host.item))
                      .arg(describeItem(item))
                      .arg(geometryString(paintedRect))
                      .arg(geometryString(hostBounds)));
}

void VisualAuditRunner::collectRowOverlapFindings(QQuickItem *item)
{
    QQuickItem *viewportRoot = m_window ? m_window->contentItem() : nullptr;
    if (!viewportRoot || !isLayoutContainer(item) || !intersectsViewport(item, viewportRoot)) {
        return;
    }

    const QList<QQuickItem *> children = visibleChildItems(item);
    if (children.size() < 2) {
        return;
    }

    QVector<QPair<QQuickItem *, QRectF>> relevantChildren;
    relevantChildren.reserve(children.size());

    for (QQuickItem *child : children) {
        if (!intersectsViewport(child, viewportRoot) || shouldSkipForOverflow(child, item)) {
            continue;
        }

        if (!isTextOrButtonVisual(child)) {
            continue;
        }

        const QRectF childRect = mapItemRectTo(child, item);
        if (isTinyVisual(childRect)) {
            continue;
        }

        relevantChildren.append({child, childRect});
    }

    if (relevantChildren.size() < 2) {
        return;
    }

    for (int i = 0; i < relevantChildren.size(); ++i) {
        for (int j = i + 1; j < relevantChildren.size(); ++j) {
            const QRectF overlap = relevantChildren.at(i).second.intersected(relevantChildren.at(j).second);
            if (overlap.width() <= kOverlapTolerance || overlap.height() <= kOverlapTolerance) {
                continue;
            }

            recordFinding(QStringLiteral("runtime-overlap"),
                          QStringLiteral("page=%1 width=%2 container=%3 first=%4 second=%5 overlap=(%6)")
                              .arg(m_pageName)
                              .arg(m_pageWidth)
                              .arg(describeItem(item))
                              .arg(describeItem(relevantChildren.at(i).first))
                              .arg(describeItem(relevantChildren.at(j).first))
                              .arg(geometryString(overlap)));
        }
    }
}

void VisualAuditRunner::collectCardRowFindings(QQuickItem *item)
{
    QQuickItem *viewportRoot = m_window ? m_window->contentItem() : nullptr;
    if (!viewportRoot) {
        return;
    }

    const QList<QQuickItem *> children = visibleChildItems(item);
    QVector<QQuickItem *> cards;
    cards.reserve(children.size());
    for (QQuickItem *child : children) {
        if (isCardLikeItem(child) && intersectsViewport(child, viewportRoot)) {
            cards.append(child);
        }
    }

    if (cards.size() < 2) {
        return;
    }

    std::sort(cards.begin(), cards.end(), [](QQuickItem *left, QQuickItem *right) {
        if (qAbs(left->y() - right->y()) > 6.0) {
            return left->y() < right->y();
        }
        return left->x() < right->x();
    });

    QVector<QVector<QQuickItem *>> rows;
    for (QQuickItem *card : cards) {
        if (rows.isEmpty() || qAbs(rows.last().first()->y() - card->y()) > 10.0) {
            rows.append({card});
        } else {
            rows.last().append(card);
        }
    }

    for (const QVector<QQuickItem *> &row : rows) {
        if (row.size() < 2) {
            continue;
        }

        qreal minHeight = row.first()->height();
        qreal maxHeight = row.first()->height();
        QStringList childTypes;
        for (QQuickItem *card : row) {
            minHeight = qMin(minHeight, card->height());
            maxHeight = qMax(maxHeight, card->height());
            childTypes.append(simplifiedTypeName(card));
        }

        if (maxHeight <= 0.0 || maxHeight - minHeight <= 10.0) {
            continue;
        }

        if ((maxHeight - minHeight) / maxHeight <= kCardHeightThresholdRatio) {
            recordFinding(QStringLiteral("runtime-card-row-mismatch"),
                          QStringLiteral("page=%1 width=%2 container=%3 rowY=%4 heights=%5/%6 children=%7")
                              .arg(m_pageName)
                              .arg(m_pageWidth)
                              .arg(simplifiedTypeName(item))
                              .arg(qRound(row.first()->y()))
                              .arg(qRound(minHeight))
                              .arg(qRound(maxHeight))
                              .arg(childTypes.join(',')));
        }
    }
}

void VisualAuditRunner::traverseItems(QQuickItem *item, const std::function<void(QQuickItem *)> &visitor) const
{
    if (!item) {
        return;
    }

    visitor(item);
    const QList<QQuickItem *> children = item->childItems();
    for (QQuickItem *child : children) {
        if (isVisibleItem(child)) {
            traverseItems(child, visitor);
        }
    }
}

void VisualAuditRunner::recordFinding(const QString &code, const QString &detail)
{
    const QString line = QStringLiteral("VISUAL_AUDIT_FAIL [%1] %2").arg(code, detail);
    if (m_dedup.contains(line)) {
        return;
    }

    m_dedup.insert(line);
    m_findings.append(line);
}
