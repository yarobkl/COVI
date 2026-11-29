import XCTest

@MainActor
final class RestaurantKitchenInteractionTests: XCTestCase {
    func testActiveTicketCountIsIndependentOfTheSelectedFilter() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "restaurant-kitchen", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        let activeTickets = app.staticTexts["kitchen-active-ticket-count"]
        XCTAssertTrue(activeTickets.waitForExistence(timeout: 15))
        XCTAssertEqual(activeTickets.label, "3 tickets actifs")
        let spaces = app.buttons["Mes espaces"]
        XCTAssertEqual(spaces.value as? String, "Le Brazza Grill, Restaurant")
        let syncStatus = app.buttons.matching(NSPredicate(
            format: "label == %@ AND value == %@",
            "État de la synchronisation", "Enregistré sur cet iPhone · iCloud non activé"
        )).firstMatch
        XCTAssertTrue(syncStatus.waitForExistence(timeout: 5))
        XCTAssertTrue(syncStatus.isHittable)
        let verticallyAligned = spaces.frame.minY < syncStatus.frame.maxY
            && syncStatus.frame.minY < spaces.frame.maxY
        XCTAssertTrue(verticallyAligned,
                      "Le sélecteur de commerce et l’état iCloud doivent partager la même rangée")
        syncStatus.tap()
        XCTAssertTrue(app.navigationBars["Synchronisation"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Enregistré sur cet iPhone · iCloud non activé"].exists)
        app.buttons["Fermer"].tap()
        XCTAssertTrue(activeTickets.waitForExistence(timeout: 5))

        let alerts = app.buttons["Alertes"]
        XCTAssertTrue(alerts.isHittable)
        XCTAssertEqual(alerts.value as? String, "2 alertes")
        alerts.tap()
        XCTAssertTrue(app.navigationBars["Alertes"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["1 ticket prêt"].exists)
        XCTAssertTrue(app.staticTexts["1 ticket en attente"].exists)
        app.buttons["Fermer"].tap()
        XCTAssertTrue(activeTickets.waitForExistence(timeout: 5))

        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@",
            "Pris en charge ·")).firstMatch.exists)
        let takeCharge = app.buttons.matching(NSPredicate(format: "label == %@", "Prendre en charge"))
        XCTAssertEqual(takeCharge.count, 2)
        XCTAssertLessThan(takeCharge.element(boundBy: 1).frame.maxY, app.tabBars.firstMatch.frame.minY)

        let ready = app.buttons["Prêts (1)"]
        XCTAssertTrue(ready.isHittable)
        ready.tap()
        XCTAssertTrue(app.buttons["Marquer servi"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@",
            "Prêt ·")).firstMatch.exists)
        XCTAssertEqual(activeTickets.label, "3 tickets actifs")

        app.buttons["Marquer servi"].tap()
        XCTAssertTrue(app.staticTexts["Aucun ticket"].waitForExistence(timeout: 8))
        XCTAssertEqual(activeTickets.label, "3 tickets actifs")
    }
}

@MainActor
final class RestaurantKitchenAccessibilityInteractionTests: XCTestCase {
    func testAccessibilityFilterMenuSelectsReadyTickets() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "restaurant-kitchen", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        let activeTickets = app.staticTexts["kitchen-active-ticket-count"]
        XCTAssertTrue(activeTickets.waitForExistence(timeout: 15))
        XCTAssertEqual(activeTickets.label, "3 tickets actifs")

        let filterMenu = app.buttons["État des tickets"]
        XCTAssertTrue(filterMenu.isHittable)
        XCTAssertEqual(filterMenu.value as? String, "À préparer (3)")
        filterMenu.tap()

        let ready = app.buttons["Prêts (1)"]
        XCTAssertTrue(ready.waitForExistence(timeout: 5))
        XCTAssertTrue(ready.isHittable)
        ready.tap()

        XCTAssertEqual(filterMenu.value as? String, "Prêts (1)")
        XCTAssertTrue(app.buttons["Marquer servi"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@",
            "Prêt ·")).firstMatch.exists)
        XCTAssertEqual(activeTickets.label, "3 tickets actifs")
    }
}
