import XCTest

@MainActor
final class SalonClientsInteractionTests: XCTestCase {
    func testDirectoryFiltersOpenAProfileAndStartABookingForThatClient() {
        let app = launchClients()
        let all = app.buttons["salon-clients-filter-Tous"]
        let upcoming = app.buttons["salon-clients-filter-RDV à venir"]

        XCTAssertTrue(all.waitForExistence(timeout: 15))
        XCTAssertTrue(upcoming.exists)
        XCTAssertTrue(app.buttons["salon-client-Mireille K."].exists)

        upcoming.tap()

        XCTAssertTrue(app.buttons["salon-client-Grâce T."].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["salon-client-Mireille K."].waitForNonExistence(timeout: 8))

        all.tap()
        let mireille = app.buttons["salon-client-Mireille K."]
        XCTAssertTrue(mireille.waitForExistence(timeout: 8))
        mireille.tap()

        XCTAssertTrue(app.navigationBars["Fiche client"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts["Préférences et notes techniques"].exists)
        XCTAssertTrue(app.staticTexts["Historique des prestations"].exists)

        let newAppointment = app.buttons["salon-profile-new-appointment"]
        XCTAssertTrue(newAppointment.waitForExistence(timeout: 8))
        newAppointment.tap()
        XCTAssertTrue(app.navigationBars["Nouveau rendez-vous"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Confirmer le rendez-vous"].exists)
        XCTAssertEqual(app.buttons["salon-booking-client"].value as? String, "Mireille K.")
        app.buttons["Annuler"].tap()
        XCTAssertTrue(app.navigationBars["Fiche client"].waitForExistence(timeout: 8))
    }

    func testCreatingAClientPersistsItInTheDirectoryAndOpensItsProfile() {
        let app = launchClients()
        let add = app.buttons["salon-clients-new-client"]

        XCTAssertTrue(add.waitForExistence(timeout: 15))
        add.tap()

        XCTAssertTrue(app.navigationBars["Ajouter un client"].waitForExistence(timeout: 8))
        let name = app.textFields["salon-new-client-name"]
        XCTAssertTrue(name.exists)
        name.tap()
        name.typeText("Ariane M.")

        let create = app.buttons["salon-new-client-create"]
        XCTAssertTrue(create.isEnabled)
        create.tap()

        let ariane = app.buttons["salon-client-Ariane M."]
        XCTAssertTrue(ariane.waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["salon-clients-filter-Tous"].label.contains("5"))
        ariane.tap()

        XCTAssertTrue(app.navigationBars["Fiche client"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts["Ariane M."].exists)
        XCTAssertTrue(app.staticTexts["Aucune prestation encaissée."].exists)
    }

    private func launchClients() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "salon-clients", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        return app
    }
}
