import XCTest

@MainActor
final class SalonMoreInteractionTests: XCTestCase {
    func testSalonMoreOpensCatalogShareCardAndSettings() {
        let app = launch(scenario: "salon-more")
        let profile = app.buttons["salon-more-profile"]

        XCTAssertTrue(profile.waitForExistence(timeout: 15))
        XCTAssertTrue(app.buttons["salon-more-report"].exists)
        XCTAssertTrue(app.buttons["salon-more-team"].exists)

        app.buttons["salon-more-catalog"].tap()
        XCTAssertTrue(app.navigationBars["Catalogue salon"].waitForExistence(timeout: 8))
        app.navigationBars["Catalogue salon"].buttons["Plus"].tap()

        let share = app.buttons["salon-more-share-card"]
        XCTAssertTrue(share.waitForExistence(timeout: 8))
        share.tap()
        XCTAssertTrue(app.navigationBars["Fiche établissement"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts["Studio Élégance"].exists)
        app.navigationBars["Fiche établissement"].buttons["Plus"].tap()

        XCTAssertTrue(profile.waitForExistence(timeout: 8))
        profile.tap()
        XCTAssertTrue(app.navigationBars["Paramètres"].waitForExistence(timeout: 8))
    }

    func testSalonSettingsExposeCloudProfileAndSecureAccess() {
        let app = launch(scenario: "salon-settings")
        let secureAccess = app.buttons["salon-settings-secure-access"]

        XCTAssertTrue(secureAccess.waitForExistence(timeout: 15))
        let cloud = app.descendants(matching: .any)["salon-settings-cloud-status"]
        XCTAssertEqual(cloud.value as? String, "Compte iCloud non vérifié")
        XCTAssertTrue(secureAccess.isHittable)

        let name = app.textFields["salon-settings-profile-name"]
        for _ in 0..<4 where !name.isHittable { app.swipeUp() }
        XCTAssertTrue(name.isHittable)
        XCTAssertEqual(name.value as? String, "Camille Démo")

        name.tap()
        name.typeKey("a", modifierFlags: .command)
        name.typeText("Camille Salon")
        let save = app.buttons["salon-settings-save-profile"]
        XCTAssertTrue(save.isEnabled)
        save.tap()
        XCTAssertTrue(app.staticTexts["salon-settings-message"].waitForExistence(timeout: 8))
        XCTAssertEqual(name.value as? String, "Camille Salon")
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
