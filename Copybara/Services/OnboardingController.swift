// Copyright (c) 2026 Anton Ustinoff. All rights reserved.
// Use and redistribution are subject to LICENSE.

import AppKit
import SwiftUI

/// Presents the first-run onboarding window and owns its lifetime.
@MainActor
final class OnboardingController {
    private let paster: Paster
    private let settings: AppSettings
    private let requestPermission: () -> Bool
    private let openSettings: () -> Void
    private(set) var window: NSWindow?

    init(paster: Paster, settings: AppSettings = .shared,
         requestPermission: (() -> Bool)? = nil,
         openSettings: (() -> Void)? = nil) {
        self.paster = paster
        self.settings = settings
        self.requestPermission = requestPermission ?? paster.requestPostEventAccess
        self.openSettings = openSettings ?? { Self.openAccessibilitySettings() }
    }

    /// Also restores guidance when keyboard event posting permission is missing.
    func showIfNeeded() {
        guard !settings.hasCompletedOnboarding || !paster.hasPostEventAccess else { return }
        show()
    }

    func show() {
        if window == nil {
            let root = OnboardingView(
                onGrant: { [weak self] in
                    guard let self else { return }
                    if !self.requestPermission() {
                        self.openSettings()
                    }
                },
                onOpenSettings: openSettings,
                onFinish: { [weak self] in self?.finish() }
            )
            let hosting = NSHostingController(rootView: root)
            let window = NSWindow(contentViewController: hosting)
            window.title = L10n.string("Welcome to Copybara")
            window.styleMask = [.titled, .closable]
            window.isReleasedWhenClosed = false
            window.center()
            self.window = window
        }
        NSApp.unhideWithoutActivation()
        NSApp.activate(ignoringOtherApps: true)
        window?.makeKeyAndOrderFront(nil)
        window?.orderFrontRegardless()
    }

    private func finish() {
        settings.hasCompletedOnboarding = true
        window?.close()
    }

    /// Opens settings for the macOS permission that controls keyboard event posting.
    static func openAccessibilitySettings(openURL: (URL) -> Bool = { NSWorkspace.shared.open($0) }) {
        let destination: URL?
        if #available(macOS 27.3, *) {
            // PostEvent moved out of the Accessibility pane in macOS 27.3.
            destination = NSWorkspace.shared.urlForApplication(withBundleIdentifier: "com.apple.systempreferences")
        } else {
            destination = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")
        }
        guard let url = destination else { return }
        _ = openURL(url)
    }
}
