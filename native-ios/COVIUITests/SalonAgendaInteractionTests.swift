import XCTest

@MainActor
final class SalonAgendaInteractionTests: XCTestCase {
    func testAgendaSwitchesBetweenTheDayListAndTheStaffPlanner() {
        let app = launchAgenda()
        let toggle = app.buttons["salon-agenda-mode-toggle"]

        XCTAssertTrue(toggle.waitForExistence(timeout: 15))
        XCTAssertEqual(toggle.label, "Afficher le planning par collaborateur")
        XCTAssertTrue(app.staticTexts["Soin Kératine · Grâce T."].exists)

        toggle.tap()

        XCTAssertTrue(app.staticTexts["Heure"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.staticTexts["Brice"].exists)
        XCTAssertTrue(app.staticTexts["Chloé"].exists)
        XCTAssertTrue(app.staticTexts["Sarah"].exists)
        XCTAssertEqual(toggle.label, "Afficher la liste du jour")

        toggle.tap()

        XCTAssertTrue(app.staticTexts["Soin Kératine · Grâce T."].waitForExistence(timeout: 8))
        XCTAssertEqual(toggle.label, "Afficher le planning par collaborateur")
    }

    func testAgendaDatePickerAndBookingOpenRealNativeRoutes() {
        let app = launchAgenda()
        let datePicker = app.buttons["salon-agenda-date-picker"]

        XCTAssertTrue(datePicker.waitForExistence(timeout: 15))
        datePicker.tap()
        XCTAssertTrue(app.navigationBars["Date de l’agenda"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Terminé"].exists)
        app.buttons["Terminé"].tap()

        let newAppointment = app.buttons["Nouveau rendez-vous"]
        XCTAssertTrue(newAppointment.waitForExistence(timeout: 8))
        newAppointment.tap()

        XCTAssertTrue(app.navigationBars["Nouveau rendez-vous"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Rendez-vous prévu"].exists)
        XCTAssertTrue(app.buttons["Passage spontané"].exists)
        XCTAssertTrue(app.buttons["Confirmer le rendez-vous"].exists)
        app.buttons["Annuler"].tap()
        XCTAssertTrue(datePicker.waitForExistence(timeout: 8))
    }

    private func launchAgenda() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "salon-agenda", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        return app
    }
}
