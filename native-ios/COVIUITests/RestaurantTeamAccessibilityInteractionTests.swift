import XCTest

@MainActor
final class RestaurantTeamAccessibilityInteractionTests: XCTestCase {
    func testPINSettingsRemainOperableAtAccessibilityXXXL() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "restaurant-team-pin",
            "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        XCTAssertTrue(app.navigationBars["Codes PIN"].waitForExistence(timeout: 15))
        XCTAssertTrue(app.staticTexts["Sécurité de caisse"].waitForExistence(timeout: 8))

        let picker = app.buttons["team-pin-operator"]
        XCTAssertTrue(picker.waitForExistence(timeout: 8))
        XCTAssertTrue(picker.isHittable)
        picker.tap()

        let patrick = app.buttons["Patrick M."]
        XCTAssertTrue(patrick.waitForExistence(timeout: 8))
        patrick.tap()
        XCTAssertTrue(picker.value as? String == "Patrick M.")

        let field = app.secureTextFields["team-pin-value"]
        makeHittable(field, in: app)
        field.tap()
        field.typeText("2468")

        let assign = app.buttons["team-pin-assign"]
        makeHittable(assign, in: app)
        XCTAssertTrue(assign.isEnabled)
    }

    private func makeHittable(_ element: XCUIElement, in app: XCUIApplication) {
        XCTAssertTrue(element.waitForExistence(timeout: 8))
        for _ in 0..<4 where !element.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(element.isHittable)
    }
}
