import XCTest

@MainActor
final class SecuritySyncInteractionTests: XCTestCase {
    func testCashierRejectsAWrongPINThenUnlocksTheRealSellSpace() {
        let app = launch("cashier-pin")

        let progress = app.descendants(matching: .any)["pin-progress"]
        XCTAssertTrue(progress.waitForExistence(timeout: 15))
        XCTAssertEqual(progress.label, "PIN saisi : 2 chiffres sur 4")

        app.buttons["pin-key-9"].tap()
        app.buttons["pin-key-9"].tap()
        XCTAssertTrue(app.staticTexts["Code PIN incorrect."].waitForExistence(timeout: 8))
        XCTAssertEqual(progress.label, "PIN saisi : 0 chiffres sur 4")

        for digit in ["1", "2", "3", "4"] {
            let key = app.buttons["pin-key-\(digit)"]
            XCTAssertTrue(key.exists)
            key.tap()
        }

        let sell = app.tabBars.buttons["Vendre"]
        XCTAssertTrue(sell.waitForExistence(timeout: 12))
        XCTAssertTrue(sell.isSelected)
        XCTAssertTrue(app.staticTexts["Catalogue"].waitForExistence(timeout: 8))
        XCTAssertFalse(app.buttons["pin-cancel"].exists)
    }

    func testSyncCentreKeepsOnlyTheActiveShopJournalAndExposesEveryState() {
        let app = launch("sync-centre")

        XCTAssertTrue(app.navigationBars["Synchronisation"].waitForExistence(timeout: 15))
        let summary = app.descendants(matching: .any)["sync-summary"]
        XCTAssertTrue(summary.exists)
        XCTAssertTrue(summary.label.contains("Mode hors ligne actif"))
        XCTAssertTrue(summary.label.contains("1 transfert iCloud en attente"))

        let sync = app.buttons["sync-now"]
        XCTAssertTrue(sync.exists)
        XCTAssertFalse(sync.isEnabled,
                       "Un compte local ne doit jamais pouvoir lancer une synchronisation iCloud propriétaire")

        let rows = app.descendants(matching: .any).matching(
            NSPredicate(format: "identifier BEGINSWITH %@", "sync-row-")
        )
        XCTAssertEqual(rows.count, 5,
                       "Le journal doit exclure l'événement injecté pour l'autre établissement")

        assertRow("sync-row-shop.v1-pending", contains: ["Nom de l’établissement modifié", "En attente"], in: app)
        assertRow("sync-row-shop.v1-syncing", contains: ["Remboursement enregistré", "En cours"], in: app)
        assertRow("sync-row-shop.v1-conflict", contains: ["Remboursement enregistré", "À vérifier"], in: app)
        assertRow("sync-row-shop.v1-synced", contains: ["Nom de l’établissement modifié", "Confirmée"], in: app)
        assertRow("sync-row-business.v1-pending", contains: ["Ajustement de stock", "Journal local"], in: app)
    }

    private func launch(_ scenario: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", scenario,
            "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        return app
    }

    private func assertRow(_ identifier: String, contains values: [String], in app: XCUIApplication) {
        let row = app.descendants(matching: .any)[identifier]
        XCTAssertTrue(row.waitForExistence(timeout: 8))
        for value in values {
            XCTAssertTrue(row.label.contains(value), "\(identifier) doit exposer « \(value) »")
        }
    }
}
