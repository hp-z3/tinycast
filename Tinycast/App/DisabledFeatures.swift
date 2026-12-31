import Foundation

/// Central compile-time gate for features disconnected from startup and hidden from UI.
enum DisabledFeatures {
    static let isClipboardEnabled = false
    static let isSnippetsEnabled = false
    static let isNotesEnabled = false
    static let isEmojiEnabled = false
    static let isDictionaryEnabled = false
    static let isCameraEnabled = false
    static let isMCPEnabled = false
    static let isDictationEnabled = false
    static let isWindowManagementEnabled = false
    static let isWindowLayoutsEnabled = false
    static let isWindowRoomsEnabled = false
    static let isWindowSwitcherEnabled = false
    static let isMenuSearchEnabled = false
    static let isSystemActionsEnabled = false
    static let isCalendarEnabled = false
    static let isICloudSyncEnabled = false
    static let isBackupEnabled = false
    static let isRaycastImportEnabled = false
    static let isUpdatesEnabled = false
    static let isSupportEnabled = false
    static let isOnboardingEnabled = false

    static var isNavigationEnabled: Bool {
        isWindowSwitcherEnabled || isMenuSearchEnabled
    }

    static let hiddenSettingsTabs: Set<SettingsTab> = {
        var tabs: Set<SettingsTab> = []
        if !isICloudSyncEnabled { tabs.insert(.iCloudSync) }
        if !isSystemActionsEnabled { tabs.insert(.systemActions) }
        if !isClipboardEnabled { tabs.insert(.clipboard) }
        if !isSnippetsEnabled { tabs.insert(.snippets) }
        if !isWindowManagementEnabled && !isWindowLayoutsEnabled && !isWindowRoomsEnabled {
            tabs.insert(.windowManagement)
        }
        if !isNavigationEnabled { tabs.insert(.navigation) }
        if !isNotesEnabled { tabs.insert(.notes) }
        if !isCalendarEnabled { tabs.insert(.calendar) }
        if !isEmojiEnabled { tabs.insert(.emoji) }
        if !isDictationEnabled { tabs.insert(.dictation) }
        if !isBackupEnabled { tabs.insert(.backup) }
        return tabs
    }()

    static let hiddenCommands: Set<CommandID> = {
        var commands: Set<CommandID> = []
        if !isClipboardEnabled { commands.formUnion([.clipboardHistory, .pasteSequentially]) }
        if !isSnippetsEnabled { commands.formUnion([.searchSnippets, .createSnippet]) }
        if !isNotesEnabled { commands.formUnion([.showNotes, .createNote, .searchNotes]) }
        if !isEmojiEnabled { commands.insert(.searchEmoji) }
        if !isDictionaryEnabled { commands.insert(.define) }
        if !isCameraEnabled { commands.insert(.openCamera) }
        if !isWindowLayoutsEnabled {
            commands.formUnion([.createWindowLayout, .captureWindowLayout])
        }
        if !isWindowRoomsEnabled {
            commands.formUnion([.switchRoom, .createRoom, .switchToPreviousRoom, .tidyCurrentRoom])
        }
        if !isWindowSwitcherEnabled {
            commands.formUnion([.switchWindows, .switchWindowsBackwards])
        }
        if !isMenuSearchEnabled { commands.insert(.searchMenuItems) }
        if !isCalendarEnabled {
            commands.formUnion([
                .joinNextMeeting, .mySchedule, .createEvent, .copyMeetingLink, .openInCalendar
            ])
        }
        if !isBackupEnabled { commands.formUnion([.exportSettings, .importSettings]) }
        if !isRaycastImportEnabled { commands.insert(.importFromRaycast) }
        if !isUpdatesEnabled { commands.insert(.checkForUpdates) }
        if !isSupportEnabled { commands.insert(.support) }
        return commands
    }()

    static func isWidgetAllowed(_ widget: LauncherWidget) -> Bool {
        switch widget {
        case .agenda: isCalendarEnabled
        case .notes: isNotesEnabled
        default: true
        }
    }
}
