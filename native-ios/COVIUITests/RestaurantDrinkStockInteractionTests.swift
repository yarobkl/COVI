import XCTest

@MainActor
final class RestaurantDrinkStockInteractionTests: XCTestCase {
    func testOwnerRestocksATrackedDrinkAndPersistsTheBalance() {
        let app = launchDrinkStock()

        let row = app.otherElements["restaurant-drink-row-Eau Minérale Mayo 1,5 L"]
        XCTAssertTrue(row.waitForExistence(timeout: 15))
        XCTAssertTrue(row.label.contains("Physique : 2"))
        XCTAssertTrue(row.label.contains("0 disponible"))

        restockMayo(by: "5", in: app)

        let updated = app.otherElements["restaurant-drink-row-Eau Minérale Mayo 1,5 L"]
        XCTAssertTrue(updated.waitForExistence(timeout: 8))
        XCTAssertTrue(updated.label.contains("Physique : 7"))
        XCTAssertTrue(updated.label.contains("5 disponibles"))
    }

    private func launchDrinkStock() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "restaurant-drinks",
            "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        XCTAssertTrue(app.navigationBars["Stock boissons"].waitForExistence(timeout: 15))
        return app
    }

    private func restockMayo(by quantity: String, in app: XCUIApplication) {
        let restock = app.buttons["restaurant-drink-restock"]
        XCTAssertTrue(restock.waitForExistence(timeout: 8))
        XCTAssertTrue(restock.isHittable)
        restock.tap()
        XCTAssertTrue(app.navigationBars["Réassort"].waitForExistence(timeout: 8))

        let picker = app.buttons["restaurant-drink-selection"]
        XCTAssertTrue(picker.waitForExistence(timeout: 8))
        picker.tap()
        let mayo = app.buttons["Eau Minérale Mayo 1,5 L"]
        XCTAssertTrue(mayo.waitForExistence(timeout: 8))
        mayo.tap()

        let field = app.textFields["restaurant-drink-quantity"]
        XCTAssertTrue(field.waitForExistence(timeout: 8))
        field.tap()
        field.typeText(quantity)

        let save = app.buttons["restaurant-drink-save"]
        XCTAssertTrue(save.isEnabled)
        save.tap()
    }
}

@MainActor
final class RestaurantDrinkStockAccessibilityInteractionTests: XCTestCase {
    func testStockAndRestockRemainOperableAtAccessibilityXXXL() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "restaurant-drinks",
            "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        XCTAssertTrue(app.navigationBars["Stock boissons"].waitForExistence(timeout: 15))
        let lastRow = app.otherElements["restaurant-drink-row-Primus 65 cl (Casier)"]
        makeHittable(lastRow, in: app)
        XCTAssertTrue(lastRow.label.contains("32 disponibles"))

        let loss = app.buttons["restaurant-drink-loss"]
        makeHittable(loss, in: app)
        XCTAssertTrue(loss.isEnabled)

        let restock = app.buttons["restaurant-drink-restock"]
        XCTAssertTrue(restock.waitForExistence(timeout: 8))
        XCTAssertTrue(restock.isHittable)
        restock.tap()
        XCTAssertTrue(app.navigationBars["Réassort"].waitForExistence(timeout: 8))

        let picker = app.buttons["restaurant-drink-selection"]
        XCTAssertTrue(picker.waitForExistence(timeout: 8))
        XCTAssertTrue(picker.isHittable)
        picker.tap()
        let mayo = app.buttons["Eau Minérale Mayo 1,5 L"]
        XCTAssertTrue(mayo.waitForExistence(timeout: 8))
        mayo.tap()

        let field = app.textFields["restaurant-drink-quantity"]
        XCTAssertTrue(field.waitForExistence(timeout: 8))
        field.tap()
        field.typeText("3")
        let save = app.buttons["restaurant-drink-save"]
        XCTAssertTrue(save.isEnabled)
    }

    private func makeHittable(_ element: XCUIElement, in app: XCUIApplication) {
        XCTAssertTrue(element.waitForExistence(timeout: 8))
        for _ in 0..<6 where !element.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(element.isHittable)
    }
}
