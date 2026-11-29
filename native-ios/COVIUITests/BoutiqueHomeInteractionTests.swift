import XCTest

@MainActor
final class BoutiqueHomeInteractionTests: XCTestCase {
    func testSummaryStockArrivalsAndReceiptUseTheRecordedData() {
        let app = launch()

        XCTAssertTrue(app.navigationBars["Accueil"].waitForExistence(timeout: 15))
        let sales = app.descendants(matching: .any)["boutique-home-sales-summary"]
        XCTAssertTrue(sales.exists)
        XCTAssertTrue(normalized(sales.label).contains("53 500 FCFA"))
        XCTAssertTrue(sales.label.contains("2 ventes"))
        let cash = app.descendants(matching: .any)["boutique-home-cash-summary"]
        let mobile = app.descendants(matching: .any)["boutique-home-mobile-summary"]
        XCTAssertTrue(normalized(cash.label).contains("35 000 FCFA"))
        XCTAssertTrue(normalized(mobile.label).contains("18 500 FCFA"))

        let lowStock = app.buttons["boutique-home-low-stock"]
        XCTAssertTrue(lowStock.isHittable)
        XCTAssertTrue(lowStock.label.contains("Chemise Lin Blanc"))
        lowStock.tap()
        XCTAssertTrue(app.navigationBars["État des stocks"].waitForExistence(timeout: 8))
        back(from: "État des stocks", in: app)

        let arrivals = app.buttons["boutique-home-arrivals"]
        XCTAssertTrue(arrivals.waitForExistence(timeout: 8))
        arrivals.tap()
        XCTAssertTrue(app.navigationBars["Arrivages"].waitForExistence(timeout: 8))
        back(from: "Arrivages", in: app)

        let receipts = app.descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH 'boutique-home-receipt-'"))
        XCTAssertEqual(receipts.count, 2)
        let receipt = receipts.firstMatch
        XCTAssertTrue(receipt.waitForExistence(timeout: 8))
        for _ in 0..<3 where !receipt.isHittable { app.swipeUp() }
        XCTAssertTrue(receipt.isHittable)
        XCTAssertTrue(receipt.label.contains("FCFA"))
        receipt.tap()
        XCTAssertTrue(app.navigationBars["Reçu"].waitForExistence(timeout: 8))
    }

    func testCartShortcutOpensTheRealSellSpace() {
        let app = launch()
        let sell = app.buttons["boutique-home-start-sale"]

        XCTAssertTrue(sell.waitForExistence(timeout: 15))
        XCTAssertTrue(sell.isHittable)
        sell.tap()

        XCTAssertTrue(app.navigationBars["Vendre"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Rechercher un article par photo"].exists)
        XCTAssertTrue(app.staticTexts["Catalogue"].exists)
    }

    private func back(from title: String, in app: XCUIApplication) {
        let navigation = app.navigationBars[title]
        XCTAssertTrue(navigation.exists)
        let back = navigation.buttons.element(boundBy: 0)
        XCTAssertTrue(back.isHittable)
        back.tap()
        XCTAssertTrue(app.navigationBars["Accueil"].waitForExistence(timeout: 8))
    }

    private func normalized(_ text: String) -> String {
        text.replacingOccurrences(of: "\u{202F}", with: " ")
            .replacingOccurrences(of: "\u{00A0}", with: " ")
    }

    private func launch() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "boutique-home", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        return app
    }
}
