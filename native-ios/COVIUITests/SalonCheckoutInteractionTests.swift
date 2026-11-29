import XCTest

@MainActor
final class SalonCheckoutInteractionTests: XCTestCase {
    func testImportedAppointmentCanBePaidAndProducesAReceipt() {
        let app = launch(scenario: "salon-checkout")
        let ticket = app.staticTexts["salon-checkout-ticket-title"]

        XCTAssertTrue(ticket.waitForExistence(timeout: 15))
        XCTAssertEqual(ticket.label, "Ticket en cours · Mireille K.")
        XCTAssertTrue(app.staticTexts["Tresses Box Braids"].exists)
        XCTAssertTrue(app.staticTexts["Sérum Karité & Argan"].exists)
        let change = app.descendants(matching: .any)["salon-checkout-change"]
        XCTAssertTrue(change.exists)
        XCTAssertTrue(change.label.contains("Monnaie à rendre"))

        let pay = app.buttons["salon-checkout-pay"]
        XCTAssertTrue(pay.isEnabled)
        XCTAssertTrue(pay.isHittable)
        pay.tap()

        let confirmation = app.buttons["Je confirme avoir reçu · Espèces"]
        XCTAssertTrue(confirmation.waitForExistence(timeout: 8))
        confirmation.tap()

        XCTAssertTrue(app.staticTexts["Paiement enregistré."].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Voir et partager le dernier reçu"].exists)
        XCTAssertFalse(app.staticTexts["Tresses Box Braids"].exists)
    }

    func testCatalogFiltersSearchAndOpensTheRealProductEditor() {
        let app = launch(scenario: "salon-catalog")
        let kind = app.segmentedControls["salon-catalog-kind"]

        XCTAssertTrue(kind.waitForExistence(timeout: 15))
        XCTAssertTrue(app.buttons["salon-catalog-item-Tresses Box Braids"].exists)
        kind.buttons["Produits (1)"].tap()

        let product = app.buttons["salon-catalog-item-Sérum Karité & Argan"]
        XCTAssertTrue(product.waitForExistence(timeout: 8))
        XCTAssertFalse(app.buttons["salon-catalog-item-Tresses Box Braids"].exists)

        let search = app.textFields["salon-catalog-search"]
        XCTAssertTrue(search.isHittable)
        search.tap()
        search.typeText("Karité")
        XCTAssertTrue(product.exists)

        product.tap()
        XCTAssertTrue(app.navigationBars["Fiche catalogue"].waitForExistence(timeout: 8))
        let stock = app.descendants(matching: .any)["salon-catalog-physical-stock"]
        XCTAssertTrue(stock.waitForExistence(timeout: 8))
        XCTAssertEqual(stock.value as? String, "5")
    }

    private func launch(scenario: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", scenario, "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        return app
    }
}
