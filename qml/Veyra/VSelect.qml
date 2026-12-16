import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "Keyboard.js" as K
Rectangle {
    id: sel
    property string value: ""
    property string displayValue: value
    readonly property bool compactLabel: displayValue !== value
    readonly property var selectedOption: options.find(o => o.label === value) || ({})
    readonly property color valueColor: selectedOption.danger === true ? Theme.err
                                       : selectedOption.gold === true ? Theme.warn : Theme.t1
    property var options: []      // [{ id, label, danger?, gold? }]
    // .pop h6: the design titles a select's menu with the row label (core.js sel()).
    property string title: ""
    signal picked(string id)

    implicitWidth: 150
    implicitHeight: compactLabel ? 32 : Math.max(32, valueLabel.implicitHeight + 10)
    radius: Theme.rCtl
    // Crisp elevated minimalist input surface: pure white in Light, clean slate/indigo in Dark/Dusk.
    opacity: enabled ? 1 : 0.45
    color: Theme.light
         ? ((hover.hovered && !menu.visible) ? "#FAFBFD" : "#FFFFFF")
         : Theme.dusk
         ? ((hover.hovered || menu.visible) ? "#2B2847" : "#23203B")
         : ((hover.hovered || menu.visible) ? "#27272F" : "#1F1F26")
    border.width: 1
    border.color: (activeFocus || menu.visible)
                ? Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, 0.72)
                : hover.hovered
                ? (Theme.light ? Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, 0.42) : Qt.rgba(1, 1, 1, 0.20))
                : (Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.14) : Qt.rgba(1, 1, 1, 0.10))
    Behavior on color { ColorAnimation { duration: Theme.d(180); easing.type: Easing.OutCubic } }
    Behavior on border.color { ColorAnimation { duration: Theme.d(180); easing.type: Easing.OutCubic } }
    Rectangle {
        z: -1
        visible: sel.enabled
        anchors.fill: parent
        anchors.topMargin: 1
        anchors.bottomMargin: -1
        radius: sel.radius
        color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.04) : Qt.rgba(0, 0, 0, 0.22)
    }
    HoverHandler { id: hover; cursorShape: Qt.PointingHandCursor }
    function openMenu() { menu.openAt(sel, "down") }
    TapHandler { gesturePolicy: TapHandler.WithinBounds; longPressThreshold: 0; onTapped: sel.openMenu() }

    // Keyboard and screen readers: Tab reaches it, Space/Enter/Down open the
    // menu (arrows and Enter pick there), Narrator reads row label and value.
    activeFocusOnTab: enabled
    Accessible.role: Accessible.ComboBox
    Accessible.name: menu.title
    Accessible.description: sel.value
    Accessible.onPressAction: sel.openMenu()
    Keys.onShortcutOverride: event => event.accepted = K.isActivateKey(event) || event.key === Qt.Key_Down
    Keys.onPressed: event => {
        if (K.activate(event, () => sel.openMenu())) return
        if (event.key === Qt.Key_Down) { event.accepted = true; sel.openMenu() }
    }
    VFocusRing {}

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 10
        Text {
            id: valueLabel
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            text: sel.displayValue
            color: sel.valueColor
            font.family: Theme.fontUi
            font.pixelSize: Theme.fsBody
            font.weight: Font.Medium
            renderType: Theme.textRender
            wrapMode: sel.compactLabel ? Text.NoWrap : Text.Wrap
            elide: sel.compactLabel ? Text.ElideRight : Text.ElideNone
        }
        VIcon {
            name: "down"
            size: 14
            color: menu.visible ? Theme.accent : (hover.hovered ? Theme.t2 : Theme.t3)
            rotation: (!Theme.reduced && menu.visible) ? 180 : 0
            Behavior on color { ColorAnimation { duration: Theme.d(160); easing.type: Easing.OutCubic } }
            Behavior on rotation { NumberAnimation { duration: Theme.d(200); easing.type: Easing.OutCubic } }
        }
    }

    ToolTip.visible: hover.hovered && (sel.compactLabel || valueLabel.truncated)
    ToolTip.delay: 500
    ToolTip.text: sel.value

    VMenu {
        id: menu
        // Keep select dropdowns clean without repeating the row label as a header.
        title: sel.title
        items: sel.options.map(o => ({ label: o.label, checked: o.label === sel.value, disabled: o.disabled === true, danger: o.danger === true, gold: o.gold === true, note: o.note || "" }))
        onPicked: (i, o) => sel.picked(sel.options[i].id)
    }
}
