import XCTest

@MainActor
final class SalonTodayInteractionTests: XCTestCase {
    func testTodayOpensAnExistingAppointmentAndReturnsToTheDashboard() {
        let app = launchToday()
        let appointment = app.buttons.matching(
            identifier: "salon-today-open-appointment"
        ).firstMatch

        XCTAssertTrue(app.staticTexts["4 rendez-vous"].waitForExistence(timeout: 15))
        XCTAssertTrue(app.staticTexts["Passages spontanés"].exists)
        XCTAssertTrue(app.staticTexts["Prochains rendez-vous"].exists)
        XCTAssertTrue(appointment.waitForExistence(timeout: 8))

        appointment.tap()

        XCTAssertTrue(app.navigationBars["Modifier le rendez-vous"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Enregistrer le changement"].exists)
        app.navigationBars["Modifier le rendez-vous"].buttons.firstMatch.tap()
        XCTAssertTrue(app.staticTexts["4 rendez-vous"].waitForExistence(timeout: 8))
    }

    func testTodayCreatesAnAppointmentThroughTheNativeBookingSheet() {
        let app = launchToday()
        let newAppointment = app.buttons["salon-today-new-appointment"]

        XCTAssertTrue(newAppointment.waitForExistence(timeout: 15))
        newAppointment.tap()

        XCTAssertTrue(app.navigationBars["Nouveau rendez-vous"].waitForExistence(timeout: 8))
        XCTAssertTrue(app.buttons["Rendez-vous prévu"].exists)
        XCTAssertTrue(app.buttons["Passage spontané"].exists)
        XCTAssertTrue(app.buttons["Confirmer le rendez-vous"].exists)
        app.buttons["Annuler"].tap()

        XCTAssertTrue(newAppointment.waitForExistence(timeout: 8))
    }

    private func launchToday() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "salon-today", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        return app
    }
}
