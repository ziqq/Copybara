// Copyright (c) 2026 Anton Ustinoff. All rights reserved.
// Use and redistribution are subject to LICENSE.

#if DEBUG
import AppKit
import SwiftUI

/// Captures production views with isolated, localized demo data.
@MainActor
enum ScreenshotRenderer {
    private enum Shot: String {
        case history
        case pins
        case settings
    }

    private static let canvas = NSSize(width: 1440, height: 900)
    private static let popupScale: CGFloat = 1.92
    private static let popupTop: CGFloat = 119
    private static var window: NSWindow?

    static func showPopup() {
        let shot = ProcessInfo.processInfo.environment["COPYBARA_SHOT"].flatMap(Shot.init) ?? .history
        if shot == .settings {
            showSettings()
            return
        }
        guard LiquidGlass.isSupported else {
            fatalError("App Store popup screenshots require native Liquid Glass")
        }
        guard let backdropURL = Bundle.main.url(forResource: "StoreBackdrop", withExtension: "png"),
              let backdrop = NSImage(contentsOf: backdropURL) else {
            fatalError("App Store screenshot backdrop is missing from the fixture bundle")
        }

        let model = PopupOO.preview(shot == .pins ? pinnedItems() : sampleItems())
        let popupHeight = PopupMetrics.totalHeight(for: model.results.count) * popupScale
        let scene = ZStack {
            Image(nsImage: backdrop)
                .resizable()
                .frame(width: canvas.width, height: canvas.height)
            PopupView(oo: model, autoFocus: false, useGlass: true, onCommit: { _ in })
                .scaleEffect(popupScale)
                .position(x: canvas.width / 2, y: popupTop + popupHeight / 2)
        }
        .frame(width: canvas.width, height: canvas.height)
        .clipped()
        .environment(\.colorScheme, .dark)
        .accentColor(Color("AccentColor"))

        let panel = NSWindow(contentRect: NSRect(origin: .zero, size: canvas),
                             styleMask: [.borderless], backing: .buffered, defer: false)
        panel.isReleasedWhenClosed = false
        panel.hasShadow = false
        panel.ignoresMouseEvents = true
        panel.appearance = NSAppearance(named: .darkAqua)
        panel.contentView = NSHostingView(rootView: scene)
        panel.center()
        panel.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        window = panel
    }

    private static func showSettings() {
        let defaults = AppSettings.shared
        defaults.historySize = 150
        defaults.historyRetentionDays = 30
        defaults.popupPosition = .center
        defaults.searchMode = .exact

        NSApp.setActivationPolicy(.regular)
        let controller = SettingsWindowController()
        controller.show()
        controller.window?.appearance = NSAppearance(named: .darkAqua)
        NSApp.activate(ignoringOtherApps: true)
        controller.window?.makeKeyAndOrderFront(nil)
        window = controller.window
    }

    private static func localized(_ english: String, _ russian: String) -> String {
        Locale.preferredLanguages.first?.hasPrefix("ru") == true ? russian : english
    }

    private static func pinnedItems() -> [ClipItemDO] {
        let entries = [
            (localized("Reply template", "Шаблон ответа"),
             localized("Thanks! I'll get back to you tomorrow.", "Спасибо! Отвечу завтра.")),
            (localized("Project file", "Файл проекта"),
             localized("Approved brief.pdf", "Утверждённый бриф.pdf")),
            (localized("Meeting room", "Переговорная"),
             localized("Second floor, room 204", "Второй этаж, кабинет 204")),
            (localized("Export format", "Формат экспорта"),
             localized("PDF and PNG at 2×", "PDF и PNG в масштабе 2×")),
            (localized("Delivery hours", "Часы доставки"),
             localized("Weekdays, 10:00–18:00", "Будни, с 10:00 до 18:00")),
            (localized("Invoice deadline", "Срок оплаты"),
             localized("Send invoices by the 15th.", "Отправляйте счета до 15-го числа.")),
        ]
        return entries.enumerated().map { index, entry in
            ClipItemDO(kind: index == 1 ? .file : .text, preview: entry.1,
                       createdAt: Date().addingTimeInterval(-Double(3600 * (index + 1))),
                       isPinned: true, copyCount: index == 0 ? 3 : 1, note: entry.0)
        }
    }

    static func sampleItems() -> [ClipItemDO] {
        let now = Date()
        let iconPNG = AppIconProvider.applicationIcon.tiffRepresentation
            .flatMap(NSBitmapImageRep.init(data:))?
            .representation(using: .png, properties: [:])

        return [
            ClipItemDO(preview: localized("The slides will be ready by 3 p.m.", "Слайды будут готовы к 15:00."),
                       createdAt: now.addingTimeInterval(-24)),
            ClipItemDO(kind: .file, preview: localized("Meeting agenda.pdf", "Повестка встречи.pdf"),
                       createdAt: now.addingTimeInterval(-64)),
            ClipItemDO(kind: .snippet, preview: localized("Follow-up email", "Итоги встречи"),
                       createdAt: now.addingTimeInterval(-118),
                       pasteText: localized("Thanks for meeting today. Here's what we agreed on.",
                                            "Спасибо за встречу! Коротко о том, что мы решили.")),
            ClipItemDO(preview: "https://example.com/brief", createdAt: now.addingTimeInterval(-245)),
            ClipItemDO(kind: .image, preview: localized("App icon sketch", "Эскиз иконки"),
                       createdAt: now.addingTimeInterval(-441), data: iconPNG),
            ClipItemDO(kind: .rtf, preview: localized("Agenda for Friday", "План на пятницу"),
                       createdAt: now.addingTimeInterval(-780)),
            ClipItemDO(preview: localized("Ready for review", "Готово к согласованию"),
                       createdAt: now.addingTimeInterval(-1260), copyCount: 2),
        ]
    }
}
#endif
