import XCTest

@MainActor
final class ShopHeaderInteractionTests: XCTestCase {
    func testCompactPhoneHeaderPreservesTheBusinessNameAndRealControls() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "shop-header", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        let spaces = app.buttons["Mes espaces"]
        XCTAssertTrue(spaces.waitForExistence(timeout: 15))
        XCTAssertEqual(spaces.value as? String, "Maison Kaboum, Boutique")

        let syncStatus = app.buttons.matching(NSPredicate(
            format: "label == %@ AND value == %@",
            "État de la synchronisation", "Enregistré sur cet iPhone · iCloud non activé"
        )).firstMatch
        XCTAssertTrue(syncStatus.waitForExistence(timeout: 5))
        XCTAssertTrue(syncStatus.isHittable)
        XCTAssertLessThanOrEqual(syncStatus.frame.width, 44.5,
                                 "Sur un iPhone, le statut doit rester compact pour préserver le nom du commerce")
        XCTAssertGreaterThan(spaces.frame.width, 190,
                             "Le sélecteur doit conserver assez de largeur pour un nom d'établissement courant")

        let alerts = app.buttons["Alertes"]
        XCTAssertTrue(alerts.isHittable)
        XCTAssertLessThanOrEqual(alerts.frame.width, 44.5)
        XCTAssertLessThan(spaces.frame.maxX, alerts.frame.minX)
        XCTAssertLessThan(alerts.frame.maxX, syncStatus.frame.minX)

        syncStatus.tap()
        XCTAssertTrue(app.navigationBars["Synchronisation"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Enregistré sur cet iPhone · iCloud non activé"].exists)
        app.buttons["Fermer"].tap()
        XCTAssertTrue(spaces.waitForExistence(timeout: 5))
    }
}
