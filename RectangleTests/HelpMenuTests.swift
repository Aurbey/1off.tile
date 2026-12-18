import AppKit
import XCTest
@testable import Rectangle

final class HelpMenuTests: XCTestCase {
    @MainActor
    func testHelpActionsThroughMainAndStatusMenus() throws {
        let delegate = try XCTUnwrap(NSApp.delegate as? AppDelegate)
        let openURL = delegate.openHelpURL
        let showTab = delegate.showHelpTab
        defer {
            delegate.openHelpURL = openURL
            delegate.showHelpTab = showTab
        }
        var urls: [String] = []
        var tabs: [SettingsTabViewController.Tab] = []
        delegate.openHelpURL = { urls.append($0.absoluteString) }
        delegate.showHelpTab = { tabs.append($0) }

        let menus = [
            try XCTUnwrap(delegate.productHelpMenu),
            try XCTUnwrap(delegate.mainStatusMenu.item(withTitle: "Help")?.submenu),
            try XCTUnwrap(delegate.unauthorizedMenu.item(withTitle: "Help")?.submenu)
        ]
        for menu in menus {
            urls.removeAll()
            tabs.removeAll()
            let items = menu.items.filter { $0.target === delegate }
            XCTAssertEqual(items.map(\.title), [
                "1off.tile Help", "Keyboard Shortcuts", "Report a Bug…",
                "Request a Feature…", "GitHub Repository"
            ])
            for item in items {
                menu.performActionForItem(at: menu.index(of: item))
            }
            XCTAssertEqual(tabs, [.shortcuts])
            XCTAssertEqual(urls, [
                "https://github.com/Aurbey/1off.tile#help",
                "https://github.com/Aurbey/1off.tile/issues/new?template=bug_report.md",
                "https://github.com/Aurbey/1off.tile/issues/new?template=feature_request.md",
                "https://github.com/Aurbey/1off.tile"
            ])
        }
    }
}
