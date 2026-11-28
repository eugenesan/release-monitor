/*
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Icon name chooser: live preview, editable combo box with presets, any other icon name can be typed.
 */
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

RowLayout {
    id: field

    property string value: ""
    property var presets: []
    signal edited(string text)

    spacing: Kirigami.Units.smallSpacing

    // shows the icon as the panel would; a missing name shows "image-missing"
    Kirigami.Icon {
        source: field.value
        fallback: "image-missing"
        Layout.preferredWidth: Kirigami.Units.iconSizes.medium
        Layout.preferredHeight: Kirigami.Units.iconSizes.medium
    }

    QQC2.ComboBox {
        id: combo
        Layout.fillWidth: true
        Layout.minimumWidth: Kirigami.Units.gridUnit * 14
        editable: true
        model: field.presets

        function sync() {
            // while the user types, the text already equals the value: do not touch it (keeps the cursor)
            if (contentItem && contentItem.activeFocus && editText === field.value) return;
            currentIndex = field.presets.indexOf(field.value);
            if (editText !== field.value) editText = field.value;
        }

        Connections {
            target: field
            function onValueChanged() { combo.sync(); }
            function onPresetsChanged() { combo.sync(); }
        }
        Component.onCompleted: sync()

        onActivated: index => field.edited(field.presets[index])
        onAccepted: field.edited(editText)

        Connections {
            target: combo.contentItem
            ignoreUnknownSignals: true
            function onTextEdited() { field.edited(combo.editText) }
        }
    }
}
