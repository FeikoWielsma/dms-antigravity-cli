import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins
import "translations.js" as Tr

PluginSettings {
    id: root
    pluginId: "antigravityUsage"

    property string lang: Qt.locale().name.split(/[_-]/)[0]
    function tr(key) {
        return Tr.tr(key, lang);
    }

    StyledText {
        width: parent.width
        text: root.tr("Antigravity Usage")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Medium
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: root.tr("Monitor your Google Antigravity (agy) usage. The 5-hour and weekly limits are read from the same Cloud Code backend the agy CLI uses.")
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    SliderSetting {
        settingKey: "refreshInterval"
        label: root.tr("Refresh Interval")
        description: root.tr("How often to fetch usage data (minutes)")
        defaultValue: 2
        minimum: 2
        maximum: 15

        unit: "min"
        leftIcon: "schedule"
    }

    ToggleSetting {
        settingKey: "showIcon"
        label: root.tr("Show Antigravity icon")
        description: root.tr("Show the Antigravity logo in the taskbar pill")
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "useAccentColor"
        label: root.tr("Tint icon with accent color")
        description: root.tr("Use the DMS accent color for the icon instead of the Antigravity blue")
        defaultValue: false
    }
}
