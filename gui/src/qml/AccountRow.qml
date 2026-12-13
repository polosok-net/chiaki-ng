import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Controls.Material

import org.streetpea.chiaking

RowLayout {
    property string mac
    property var accounts: []
    property var picked: null
    property bool showArrows
    readonly property string selected: (accounts.find(a => a.profile === picked) || accounts.find(a => a.current) || accounts[0] || {profile: ""}).profile

    function next(step) {
        const profiles = accounts.map(a => a.profile);
        return profiles[(profiles.indexOf(selected) + step + profiles.length) % profiles.length];
    }

    Label { text: "◀"; visible: showArrows && accounts.length > 1 }

    Repeater {
        model: accounts
        Button {
            text: modelData.label
            flat: true
            highlighted: modelData.profile === selected
            font.bold: modelData.current
            focusPolicy: Qt.NoFocus
            onClicked: Chiaki.connectToHostAs(mac, modelData.profile)
            Material.roundedScale: Material.SmallScale
        }
    }

    Label { text: "▶"; visible: showArrows && accounts.length > 1 }
}
