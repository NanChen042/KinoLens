// .pop / .opt — the design's popover menu (core.js app.menu, app.css .pop).
//
// Items: [{ label, note, icon, checked, disabled, danger, gold, tag, sep, head }] like the design's
// list; `picked(index, item)` fires 130 ms after the click, once the check has moved,
// and the menu closes (core.js: setTimeout(() => { closeMenu(); onPick(o) }, 130)).
// Opening (M14): opacity .15s, scale .9 -> 1 and translate 0 8px -> 0 over .45s
// --spring, from the anchor's centre on the edge nearest the anchor.
// The check (M15): opacity .15s, scale .4 -> 1 over .4s --spring.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

Popup {
    id: pop
    property string title: ""
    property var items: []
    property Item anchorItem: null
    property Item lastAnchor: null
    property double lastHideMs: 0
    property string placement: "up"
    property bool above: false
    // Optional local-window bottom boundary for upward menus. The fullscreen
    // cinema bar uses this to keep a popover clear of the 92px playback pill.
    property real aboveLimit: -1
    readonly property bool hasChecks: items.some(o => o && o.checked === true)
    readonly property bool hasNotes: items.some(o => o && !!o.note)
    readonly property real menuAvailableWidth: Math.max(1, (parent ? parent.width : 640) - 16)
    readonly property real measuredWidth: {
        let widest = (title.length > 0 ? titleMetrics.advanceWidth(title) + 32 : 0)
        for (const o of items) {
            const extra = (hasChecks ? 42 : 24) + (o.icon ? 24 : 0) + (o.tag ? labelMetrics.advanceWidth(o.tag) + 26 : 0)
            widest = Math.max(widest, labelMetrics.advanceWidth(o.label || o.head || "") + extra)
            if (o.note) widest = Math.max(widest, Math.min(330, noteMetrics.advanceWidth(o.note) * 0.62 + 40))
        }
        return widest
    }
    width: Math.min(menuAvailableWidth, Math.max(hasNotes ? 280 : 148, anchorItem ? anchorItem.width : 0, Math.min(350, measuredWidth)))
    FontMetrics { id: labelMetrics; font.family: Theme.fontUi; font.pixelSize: Theme.fsBody; font.weight: Font.Medium }
    FontMetrics { id: titleMetrics; font.family: Theme.fontUi; font.pixelSize: 11; font.weight: Font.Medium }
    FontMetrics { id: noteMetrics; font.family: Theme.fontUi; font.pixelSize: 11 }
    signal picked(int index, var item)

    // The design's local copy of the checked flags, so the tick moves on click
    // before the owner's model catches up.
    property var checks: []
    onItemsChanged: checks = items.map(o => o.checked === true)

    function positionAtAnchor() {
        if (!anchorItem) return
        const win = anchorItem.Window.contentItem
        // The window can be gone while a queued placement still runs; without this
        // the next line throws "Cannot read property 'width' of null".
        if (!win) return
        const r = anchorItem.mapToItem(win, 0, 0)
        const ph = height
        const pw = width
        // "at": a context menu whose top-left corner sits at the pointer (the
        // anchor is a 1px item moved there), flipped to stay inside the window.
        if (placement === "at") {
            const ax = r.x + 2 + pw > win.width - 8 ? r.x - pw - 2 : r.x + 2
            const ay = r.y + 2 + ph > win.height - 8 ? r.y - ph - 2 : r.y + 2
            const cx = Math.max(8, Math.min(ax, win.width - pw - 8)), cy = Math.max(8, Math.min(ay, win.height - ph - 8))
            above = cy < r.y
            originX = r.x - cx
            const q = parent.mapFromItem(win, cx, cy)
            x = q.x; y = q.y
            return
        }
        let px = placement === "down"
            ? Math.max(8, Math.min(r.x, win.width - pw - 8))
            : Math.max(8, Math.min(r.x + anchorItem.width / 2 - pw / 2, win.width - pw - 8))
        let py = placement === "down" ? r.y + anchorItem.height + 6 : r.y - ph - 8
        if (placement !== "down" && aboveLimit >= 0)
            py = Math.min(py, aboveLimit - ph)
        if (py < 8)
            py = placement !== "down" && aboveLimit >= 0 ? 8 : r.y + anchorItem.height + 6
        if (py + ph > win.height - 8) py = Math.max(8, r.y - ph - 8)
        above = py < r.y
        originX = r.x + anchorItem.width / 2 - px
        const p = parent.mapFromItem(win, px, py)
        x = p.x; y = p.y
    }
    // place: "up" (the design's default), "down" (selects) or "at" (context
    // menus, at the pointer). Clicking the same anchor while open (or right as
    // PressOutside closes it) toggles the menu closed cleanly instead of re-opening.
    function openAt(anchor, place) {
        const now = Date.now()
        if (place !== "at" && ((pop.visible && anchorItem === anchor)
                               || (lastAnchor === anchor && (now - lastHideMs) < 260))) {
            lastAnchor = null
            pop.close()
            return
        }
        anchorItem = anchor
        lastAnchor = anchor
        placement = place
        checks = items.map(o => o.checked === true)
        contentItem.width = width - leftPadding - rightPadding
        contentItem.ensurePolished()
        col.ensurePolished()
        positionAtAnchor()
        open()
    }
    onHeightChanged: if (visible && anchorItem) positionAtAnchor()
    onWidthChanged: if (visible && anchorItem) positionAtAnchor()
    Connections {
        target: pop.parent
        function onWidthChanged() { if (pop.visible) Qt.callLater(pop.positionAtAnchor) }
        function onHeightChanged() { if (pop.visible) Qt.callLater(pop.positionAtAnchor) }
    }
    Connections {
        target: pop.anchorItem
        function onXChanged() { if (pop.visible) Qt.callLater(pop.positionAtAnchor) }
        function onYChanged() { if (pop.visible) Qt.callLater(pop.positionAtAnchor) }
    }
    property real originX: width / 2
    // For the motion probe.
    readonly property real motionScale: motion.s
    // Software drawing (the default since 2.1.1) puts every glyph on a whole
    // pixel, and a label left of its place by any fraction lands a full pixel
    // left. The spring's tail swings scale and lift past their end values and
    // back (1.043, 0.99 and 1.001 of the way at 24%, 44% and 61%), under half
    // a pixel on a normal menu, so each opening moved every label 1 px
    // sideways and back twice (screen recordings, 2026-11-06). With software
    // drawing the opening therefore stops where the spring first reaches its
    // end; GPU drawing still draws the whole spring.
    property bool holdLanding: (typeof vySoftwareUi !== "undefined" && vySoftwareUi)
        || contentItem.GraphicsInfo.api === GraphicsInfo.Software
    onAboutToShow: { motion.opening = true; motion.landed = false; keyIndex = -1 }
    // Keyboard: Up/Down move a highlight over the enabled options, Enter or Space
    // picks it (as a click would); Esc closes through closePolicy.
    property int keyIndex: -1
    function stepKey(direction) {
        const n = items.length
        let i = keyIndex < 0 ? (direction > 0 ? -1 : n) : keyIndex
        for (let k = 0; k < n; ++k) {
            i = (i + direction + n) % n
            const o = items[i]
            if (o && !o.sep && !o.head && !o.disabled) { keyIndex = i; return }
        }
    }
    // A click or Enter on option `i`: tick it, then report it after the tick shows.
    function pick(i) {
        checks = items.map((o, k) => k === i)
        pickTimer.index = i
        pickTimer.restart()
    }
    function pickKey() { if (keyIndex >= 0 && keyIndex < items.length) pick(keyIndex) }
    onAboutToHide: {
        lastHideMs = Date.now()
        motion.opening = false
        motion.landed = false
    }

    parent: Overlay.overlay
    padding: 0
    modal: false
    // Takes focus so Esc closes it (CloseOnEscape needs the popup focused).
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    implicitHeight: Math.min(540, Math.max(1, (parent ? parent.height : 640) - 96), col.implicitHeight + 10)
    background: null

    enter: Transition {
        ParallelAnimation {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.d(150); easing.type: Easing.OutCubic }
            NumberAnimation { target: motion; property: "dy"; from: pop.above ? 6 : -6; to: 0; duration: Theme.d(170); easing.type: Easing.OutCubic }
        }
    }
    exit: Transition {
        ParallelAnimation {
            NumberAnimation { property: "opacity"; to: 0; duration: Theme.d(100); easing.type: Easing.OutCubic }
            NumberAnimation { target: motion; property: "dy"; to: pop.above ? 4 : -4; duration: Theme.d(100); easing.type: Easing.OutCubic }
        }
    }
    QtObject {
        id: motion
        property real s: 1
        property real dy: 0
        // Set once the opening motion finishes; holdLanding keeps it snapped cleanly.
        property bool opening: false
        property bool landed: false
        onDyChanged: if (opening && Math.abs(dy) < 0.5) landed = true
        readonly property bool held: landed && pop.holdLanding
    }

    // Popup itself is not an Item, so one content item carries the shadow, the panel
    // and the list, and the scale/translate motion with them.
    contentItem: Item {
        // Cut out of the native video window (main.cpp syncVideoCovers).
        objectName: "videoCover"
        property real coverRadius: 11
        focus: true
        Keys.onUpPressed: pop.stepKey(-1)
        Keys.onDownPressed: pop.stepKey(1)
        Keys.onReturnPressed: pop.pickKey()
        Keys.onEnterPressed: pop.pickKey()
        Keys.onSpacePressed: pop.pickKey()
        Keys.onShortcutOverride: event => {
            if ([Qt.Key_Up, Qt.Key_Down, Qt.Key_Return, Qt.Key_Enter, Qt.Key_Space].indexOf(event.key) >= 0) event.accepted = true
        }
        Accessible.role: Accessible.PopupMenu
        Accessible.name: pop.title
        transform: [
            Scale {
                origin.x: pop.originX
                origin.y: pop.above ? pop.height : 0
                xScale: 1
                yScale: 1
            },
            Translate { y: motion.held ? 0 : Math.round(motion.dy) }
        ]
        Loader {
            active: !(typeof vySoftwareUi !== "undefined" && vySoftwareUi)
            anchors.fill: parent
            sourceComponent: Item {
                Rectangle {
                    id: shadowSrc
                    anchors.fill: parent
                    radius: 11
                    color: "black"
                    visible: false
                }
                MultiEffect {
                    source: shadowSrc
                    anchors.fill: shadowSrc
                    shadowEnabled: true
                    shadowColor: Theme.light ? Qt.rgba(0.06, 0.09, 0.16, 0.08) : Qt.rgba(0, 0, 0, 0.38)
                    shadowBlur: 0.65
                    blurMax: 22
                    shadowVerticalOffset: 4
                    autoPaddingEnabled: true
                }
            }
        }
        Loader {
            active: typeof vySoftwareUi !== "undefined" && vySoftwareUi
            anchors.fill: parent
            sourceComponent: Item {
                Rectangle {
                    anchors.fill: parent
                    anchors.topMargin: 2
                    anchors.bottomMargin: -2
                    radius: 11
                    color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.045) : Qt.rgba(0, 0, 0, 0.20)
                }
            }
        }
        Rectangle {
            anchors.fill: parent
            radius: 11
            color: Theme.light ? "#FFFFFF"
                 : Theme.dusk  ? "#1E1C33"
                               : "#1B1B21"
            border.width: 1
            border.color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.11) : Qt.rgba(1, 1, 1, 0.11)
            Rectangle {
                anchors.top: parent.top
                anchors.topMargin: 1
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.leftMargin: 10
                anchors.rightMargin: 10
                height: 1
                color: Theme.light ? Qt.rgba(1, 1, 1, 0.90) : Qt.rgba(1, 1, 1, 0.10)
            }
        }
        Flickable {
            id: menuFlick
            anchors.fill: parent
            anchors.margins: 5
            clip: true
            contentHeight: col.implicitHeight
            implicitHeight: col.implicitHeight
            boundsBehavior: Flickable.StopAtBounds
            ScrollBar.vertical: VScrollBar { }
            ColumnLayout {
                id: col
                width: menuFlick.width - (menuFlick.contentHeight > menuFlick.height ? 8 : 0)
                spacing: 2
                // .pop h6
                Text {
                    visible: pop.title.length > 0
                    Layout.fillWidth: true
                    Layout.minimumWidth: 0
                    wrapMode: Text.Wrap
                    Layout.topMargin: 4
                    Layout.bottomMargin: 3
                    Layout.leftMargin: 10
                    Layout.rightMargin: 10
                    text: pop.title
                    color: Theme.t3
                    font.family: Theme.fontUi
                    font.pixelSize: 11
                    font.weight: Font.DemiBold
                    font.letterSpacing: 0.4
                    opacity: 0.8
                    renderType: Theme.textRender
                }
                Repeater {
                    model: pop.items
                    delegate: Loader {
                        id: row
                        required property var modelData
                        required property int index
                        Layout.fillWidth: true
                        sourceComponent: modelData.sep ? sepC : modelData.head ? headC : optC
                        Component {
                            id: sepC
                            Item {
                                implicitHeight: 9
                                Rectangle {
                                    x: 10; width: parent.width - 20; y: 4; height: 1
                                    color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.065) : Qt.rgba(1, 1, 1, 0.075)
                                }
                            }
                        }
                        Component {
                            id: headC
                            Text {
                                topPadding: 6; bottomPadding: 4; leftPadding: 10; rightPadding: 10
                                text: row.modelData.head
                                color: Theme.t3
                                font.family: Theme.fontUi
                                font.pixelSize: 11
                                font.weight: Font.DemiBold
                                font.letterSpacing: 0.3
                                opacity: 0.82
                                renderType: Theme.textRender
                                wrapMode: Text.Wrap
                            }
                        }
                        Component {
                            id: optC
                            // Compact modern minimalist menu option row.
                            Rectangle {
                                implicitHeight: Math.max(32, optRow.implicitHeight + (row.modelData.note ? 14 : 10))
                                radius: 7
                                opacity: row.modelData.disabled ? 0.4 : 1
                                color: {
                                    const hot = (optHover.hovered || pop.keyIndex === row.index) && !row.modelData.disabled
                                    const pressed = optTap.pressed && !row.modelData.disabled
                                    if (pop.checks[row.index] === true) {
                                        return Theme.light
                                            ? Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, pressed ? 0.16 : hot ? 0.13 : 0.085)
                                            : Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, pressed ? 0.24 : hot ? 0.20 : 0.14)
                                    }
                                    if (pressed) {
                                        return Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.085) : Qt.rgba(1, 1, 1, 0.12)
                                    }
                                    if (hot) {
                                        return Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.055) : Qt.rgba(1, 1, 1, 0.08)
                                    }
                                    return "transparent"
                                }
                                Behavior on color { ColorAnimation { duration: Theme.d(140); easing.type: Easing.OutCubic } }
                                border.width: pop.keyIndex === row.index ? 1 : 0
                                border.color: Theme.accent
                                Accessible.role: Accessible.MenuItem
                                Accessible.name: row.modelData.label
                                Accessible.checkable: true
                                Accessible.checked: pop.checks[row.index] === true
                                RowLayout {
                                    id: optRow
                                    anchors.left: parent.left; anchors.right: parent.right
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.leftMargin: 10; anchors.rightMargin: 10
                                    spacing: 9
                                    VIcon {
                                        visible: !!row.modelData.icon
                                        name: row.modelData.icon || ""
                                        size: 14
                                        color: row.modelData.danger === true ? Theme.err
                                             : (optHover.hovered || pop.checks[row.index] === true) ? Theme.accent : Theme.t3
                                        Behavior on color { ColorAnimation { duration: Theme.d(150); easing.type: Easing.OutCubic } }
                                    }
                                    ColumnLayout {
                                        Layout.fillWidth: true
                                        Layout.minimumWidth: 0
                                        spacing: row.modelData.note ? 3 : 1
                                        Text {
                                            id: optLabel
                                            objectName: "vmenu-option-label"
                                            Layout.fillWidth: true
                                            Layout.minimumWidth: 0
                                            text: row.modelData.label
                                            color: row.modelData.danger === true ? Theme.err
                                                   : row.modelData.gold === true ? Theme.warn
                                                   : (pop.checks[row.index] === true ? Theme.accent : Theme.t1)
                                            Behavior on color { ColorAnimation { duration: Theme.d(140); easing.type: Easing.OutCubic } }
                                            font.family: Theme.fontUi
                                            font.pixelSize: Theme.fsBody
                                            font.weight: pop.checks[row.index] === true ? Font.DemiBold : Font.Medium
                                            renderType: Theme.textRender
                                            elide: Text.ElideRight
                                        }
                                        Text {
                                            visible: !!row.modelData.note
                                            Layout.fillWidth: true
                                            text: row.modelData.note || ""
                                            color: Theme.t3
                                            font.family: Theme.fontUi
                                            font.pixelSize: 11
                                            lineHeight: 1.3
                                            opacity: 0.9
                                            renderType: Theme.textRender
                                            wrapMode: Text.Wrap
                                        }
                                    }
                                    VTag { visible: !!row.modelData.tag; text: row.modelData.tag || ""; kind: row.modelData.tagKind || "" }
                                    // .chk: margin-left auto, accent, .4 -> 1 on the spring.
                                    VIcon {
                                        visible: pop.hasChecks
                                        name: "check"
                                        color: Theme.accent
                                        readonly property bool on: pop.checks[row.index] === true
                                        opacity: on ? 1 : 0
                                        scale: on ? 1 : 0.4
                                        Behavior on opacity { NumberAnimation { duration: Theme.d(150) } }
                                        Behavior on scale { NumberAnimation { duration: Theme.d(400); easing.bezierCurve: Theme.spring } }
                                    }
                                }
                                HoverHandler { id: optHover; enabled: !row.modelData.disabled; cursorShape: Qt.PointingHandCursor }
                                TapHandler {
                                    id: optTap
                                    enabled: !row.modelData.disabled
                                    gesturePolicy: TapHandler.WithinBounds
                                    longPressThreshold: 0
                                    onTapped: pop.pick(row.index)
                                }
                            }
                        }
                    }
                }
            }
        }
        Rectangle {
            visible: menuFlick.contentHeight > menuFlick.height + 2 && !menuFlick.atYEnd
            enabled: false
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 1
            height: 22
            radius: 10
            gradient: Gradient {
                GradientStop { position: 0.0; color: "transparent" }
                GradientStop {
                    position: 1.0
                    color: Theme.light ? "#FFFFFF" : Theme.dusk ? "#1E1C33" : "#1B1B21"
                }
            }
        }
    }
    Timer {
        id: pickTimer
        property int index: -1
        interval: 130
        onTriggered: { const it = pop.items[index] || {}; if (typeof veyra !== "undefined") veyra.logUi("ui-menu", (pop.title || pop.objectName || "menu") + " pick " + index + " " + (it.act || it.id || it.label || "")); pop.close(); pop.picked(index, pop.items[index]) }
    }
}
