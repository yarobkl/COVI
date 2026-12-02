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
        let shared = app.buttons.matching(NSPredicate(
            format: "label == %@",
            "Studio Élégance, Salon · Caissier, Brazzaville · XAF"
        )).firstMatch
        XCTAssertTrue(shared.exists,
                      "L'accès collaborateur actif doit rester séparé des établissements détenus")
        XCTAssertFalse(app.buttons.matching(NSPredicate(
            format: "label BEGINSWITH %@", "Ancien espace"
        )).firstMatch.exists,
                       "Un accès révoqué ne doit jamais réapparaître dans Mes espaces")

        let boutique = app.buttons.matching(NSPredicate(
            format: "label == %@",
            "Maison Kongo Style, Boutique, Brazzaville · XAF"
        )).firstMatch
        XCTAssertTrue(boutique.exists)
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
        XCTAssertTrue(app.buttons.matching(NSPredicate(
            format: "label == %@",
            "Studio Lumière, Salon, Pointe-Noire · XAF"
        )).firstMatch.exists)
        XCTAssertFalse(app.buttons["covi-spaces-add"].exists,
                       "Le plafond de trois établissements détenus doit bloquer une quatrième création")
    }
}
