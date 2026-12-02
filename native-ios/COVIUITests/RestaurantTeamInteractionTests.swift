import XCTest

@MainActor
final class RestaurantTeamInteractionTests: XCTestCase {
    func testOwnerReviewsActiveRolesAndAssignsARealCashierPIN() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "restaurant-team",
            "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        XCTAssertTrue(app.navigationBars["Équipe & Accès"].waitForExistence(timeout: 15))
        let rows = app.buttons.matching(
            NSPredicate(format: "identifier BEGINSWITH %@", "restaurant-team-member-")
        )
        XCTAssertEqual(rows.count, 4, "Le propriétaire et les trois membres actifs doivent être visibles")
        XCTAssertFalse(app.staticTexts["Collaborateur inactif"].exists,
                       "Un accès révoqué ne doit jamais rester dans l’équipe active")

        openMember(named: "Aline D.", in: rows, app: app)
        XCTAssertTrue(app.staticTexts["Caissier"].exists)
        XCTAssertTrue(app.staticTexts["PIN configuré sur cet iPhone"].exists)
        app.navigationBars.buttons.firstMatch.tap()

        openMember(named: "Patrick M.", in: rows, app: app)
        XCTAssertTrue(app.staticTexts["Cuisine"].exists)
        XCTAssertTrue(app.staticTexts["PIN non configuré sur cet iPhone"].exists)
        app.navigationBars.buttons.firstMatch.tap()

        let settings = app.buttons["restaurant-team-pin-settings"]
        XCTAssertTrue(settings.waitForExistence(timeout: 8))
        settings.tap()
        XCTAssertTrue(app.navigationBars["Codes PIN et réglages"].waitForExistence(timeout: 8))

        let picker = app.buttons["team-pin-operator"]
        XCTAssertTrue(picker.waitForExistence(timeout: 8))
        picker.tap()
        let patrick = app.buttons["Patrick M."]
        XCTAssertTrue(patrick.waitForExistence(timeout: 8))
        patrick.tap()

        let field = app.secureTextFields["team-pin-value"]
        XCTAssertTrue(field.waitForExistence(timeout: 8))
        field.tap()
        field.typeText("2468")

        let assign = app.buttons["team-pin-assign"]
        XCTAssertTrue(assign.isEnabled)
        assign.tap()
        let confirm = app.buttons["owner-command-confirm"]
        XCTAssertTrue(confirm.waitForExistence(timeout: 8))
        confirm.tap()
        XCTAssertTrue(app.staticTexts["Code attribué."].waitForExistence(timeout: 8))

        app.navigationBars.buttons.firstMatch.tap()
        let refreshedRows = app.buttons.matching(
            NSPredicate(format: "identifier BEGINSWITH %@", "restaurant-team-member-")
        )
        openMember(named: "Patrick M.", in: refreshedRows, app: app)
        XCTAssertTrue(app.staticTexts["PIN configuré sur cet iPhone"].waitForExistence(timeout: 8))
    }

    private func openMember(named name: String, in rows: XCUIElementQuery, app: XCUIApplication) {
        let row = rows.matching(NSPredicate(format: "label CONTAINS %@", name)).firstMatch
        XCTAssertTrue(row.waitForExistence(timeout: 8), "\(name) doit être présent dans l’équipe active")
        row.tap()
        XCTAssertTrue(app.navigationBars["Accès du membre"].waitForExistence(timeout: 8))
    }
}
