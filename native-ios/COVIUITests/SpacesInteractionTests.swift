import XCTest

@MainActor
final class SpacesInteractionTests: XCTestCase {
    func testSwitchesBusinessThenCreatesTheLastAvailableOwnedSpace() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "spaces-interaction",
            "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        let header = app.buttons["Mes espaces"]
        XCTAssertTrue(header.waitForExistence(timeout: 15))
        header.tap()

        XCTAssertTrue(app.staticTexts["Mes espaces"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts["Établissements détenus (2 / 3 maximum)"].exists)
        XCTAssertTrue(app.buttons["Studio Élégance"].exists,
                      "L'accès collaborateur actif doit rester séparé des établissements détenus")
        XCTAssertFalse(app.buttons["Ancien espace"].exists,
                       "Un accès révoqué ne doit jamais réapparaître dans Mes espaces")

        let boutique = app.buttons["covi-space-00000000-0000-4000-8000-000000000002"]
        XCTAssertTrue(boutique.exists)
        XCTAssertEqual(boutique.label, "Maison Kongo Style")
        XCTAssertTrue((boutique.value as? String)?.contains("Boutique") == true)
        boutique.tap()

        XCTAssertTrue(header.waitForExistence(timeout: 8))
        XCTAssertEqual(header.value as? String, "Maison Kongo Style, Boutique")

        header.tap()
        let add = app.buttons["covi-spaces-add"]
        XCTAssertTrue(add.waitForExistence(timeout: 8))
        XCTAssertTrue(add.label.contains("1 place restante"))
        add.tap()

        XCTAssertTrue(app.staticTexts["Votre établissement"].waitForExistence(timeout: 8))
        let name = app.textFields["establishment-name"]
        let city = app.textFields["establishment-city"]
        XCTAssertTrue(name.exists)
        XCTAssertTrue(city.exists)
        name.tap()
        name.typeText("Studio Lumière")
        city.tap()
        city.typeText("Pointe-Noire")

        let salon = app.buttons["establishment-kind-salon"]
        XCTAssertTrue(salon.exists)
        salon.tap()

        let create = app.buttons["establishment-create"]
        XCTAssertTrue(create.isEnabled)
        create.tap()

        XCTAssertTrue(header.waitForExistence(timeout: 8))
        XCTAssertEqual(header.value as? String, "Studio Lumière, Salon de coiffure")

        header.tap()
        XCTAssertTrue(app.staticTexts["Établissements détenus (3 / 3 maximum)"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Studio Lumière"].exists)
        XCTAssertFalse(app.buttons["covi-spaces-add"].exists,
                       "Le plafond de trois établissements détenus doit bloquer une quatrième création")
    }
}
