cmake_minimum_required(VERSION 3.21)

project(uos_design_skill_demo VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml QuickControls2)
find_package(Dtk6Declarative REQUIRED)
find_package(Dtk6Gui REQUIRED)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(uos_design_skill_demo
    src/main.cpp
    src/DtkWindowPolicy.cpp
    src/DtkWindowPolicy.h
    src/DesktopDemoBridge.cpp
    src/DesktopDemoBridge.h
    src/VisualAuditRunner.cpp
    src/VisualAuditRunner.h
)

set_source_files_properties(
    qml/Theme.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(uos_design_skill_demo
    URI SkillDemo
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/Theme.qml
        qml/components/ColorTokenChip.qml
        qml/components/AccentSwatchButton.qml
        qml/components/BrandLogo.qml
        qml/components/ComponentGalleryCard.qml
        qml/components/DesktopSceneWindow.qml
        qml/components/MetricTile.qml
        qml/components/MenuButtonFlow.qml
        qml/components/MenuNotificationShowcase.qml
        qml/components/SettingRow.qml
        qml/components/ResponsiveCardGrid.qml
        qml/components/ThemedIcon.qml
        qml/components/ShowcasePage.qml
        qml/components/SectionCard.qml
        qml/components/SidebarNavItem.qml
        qml/components/StateSceneCard.qml
        qml/components/StatusBadge.qml
        qml/components/StatusRing.qml
        qml/components/SymbolicButton.qml
        qml/components/SymbolicToolButton.qml
        qml/components/TaskRow.qml
        qml/components/TitleBarPreviewWindow.qml
        qml/components/TrendChart.qml
        qml/components/TypeScaleRow.qml
        qml/components/WindowScenePreview.qml
        qml/pages/AuditPage.qml
        qml/pages/ComponentsPage.qml
        qml/pages/ControlsPage.qml
        qml/pages/DataPage.qml
        qml/pages/OverviewPage.qml
        qml/pages/TypographyPage.qml
    RESOURCES
        qml/assets/logo-mark.svg
        qml/assets/logo-mark.png
        qml/assets/overview.svg
        qml/assets/devices.svg
        qml/assets/appearance.svg
        qml/assets/audit.svg
        qml/assets/sync.svg
        qml/assets/storage.svg
        qml/assets/chart.svg
        qml/assets/shield.svg
        qml/assets/task.svg
        qml/assets/window.svg
        qml/assets/theme-light.svg
        qml/assets/theme-dark.svg
)

target_link_libraries(uos_design_skill_demo
    PRIVATE
        Qt6::Qml
        Qt6::Quick
        Qt6::QuickControls2
        Dtk6::Declarative
        Dtk6::Gui
)

set_target_properties(uos_design_skill_demo PROPERTIES
    MACOSX_BUNDLE FALSE
    WIN32_EXECUTABLE FALSE
)
