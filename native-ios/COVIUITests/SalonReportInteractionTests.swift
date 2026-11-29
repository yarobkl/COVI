import XCTest

@MainActor
final class SalonReportInteractionTests: XCTestCase {
    func testReportChangesPeriodAndOpensRecordedAbsence() {
        let app = launch(scenario: "salon-report")

        XCTAssertTrue(app.navigationBars["Rapports salon"].waitForExistence(timeout: 15))
        XCTAssertTrue(app.staticTexts["Chiffre d’affaires total"].exists)
        XCTAssertTrue(app.staticTexts["Activité et commissions de l’équipe"].exists)

        let period = app.buttons["salon-report-period"]
        XCTAssertTrue(period.isHittable)
        period.tap()

        let day = app.buttons["Jour"]
        XCTAssertTrue(day.waitForExistence(timeout: 8))
        day.tap()
        app.buttons["Terminé"].tap()
        XCTAssertTrue(period.waitForExistence(timeout: 8))

        let absences = app.buttons["salon-report-absences"]
        for _ in 0..<3 where !absences.isHittable { app.swipeUp() }
        XCTAssertTrue(absences.isHittable)
        absences.tap()

        XCTAssertTrue(app.navigationBars["Absences clients"].waitForExistence(timeout: 8))
        assertRecordedAbsence(in: app)
    }

    func testAbsenceDiagnosticOpensTheRealDetail() {
        let app = launch(scenario: "salon-report-absences")

        XCTAssertTrue(app.navigationBars["Absences clients"].waitForExistence(timeout: 15))
        assertRecordedAbsence(in: app)
        XCTAssertFalse(app.staticTexts["Aucune absence"].exists)
    }

    private func assertRecordedAbsence(in app: XCUIApplication) {
        let row = app.descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH 'salon-report-absence-'"))
            .firstMatch
        XCTAssertTrue(row.waitForExistence(timeout: 8))
        XCTAssertTrue(row.label.contains("Cliente de démonstration"))
        XCTAssertTrue(row.label.contains("Rendez-vous de démonstration"))
        XCTAssertTrue(row.label.contains("Chloé M."))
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
