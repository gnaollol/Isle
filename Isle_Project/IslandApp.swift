import SwiftUI

@main
struct IslandApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self)
    var appDelegate

    var body: some Scene {
        MenuBarExtra {
            SettingsLink {
                Text("Settings")
            }
            .keyboardShortcut(",")

            Divider()

            Button("Quit Isle") {
                NSApplication.shared.terminate(nil)
            }
            .keyboardShortcut("q")
        } label: {
            Image("MenuBarIcon")
        }

        Settings {
            SettingsView(stickers: appDelegate.stickers, appearance: appDelegate.appearance)
        }
    }
}
