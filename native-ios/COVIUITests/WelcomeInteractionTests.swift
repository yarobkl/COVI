import XCTest

@MainActor
final class WelcomeInteractionTests: XCTestCase {
    func testWelcomeActionsFollowTheTradeArtworkAndOpenRealRoutes() {
        let app = launchWelcome()

        let tradeArtwork = app.images["Boutique, Restaurant, Salon de coiffure"]
        let start = app.buttons["Commencer"]
        let login = app.buttons["Se connecter"]
        XCTAssertTrue(tradeArtwork.waitForExistence(timeout: 15))
        XCTAssertTrue(start.exists)
        XCTAssertTrue(login.exists)
        XCTAssertTrue(start.isHittable)
        XCTAssertTrue(login.isHittable)
        XCTAssertGreaterThan(start.frame.minY, tradeArtwork.frame.maxY)
        XCTAssertLessThanOrEqual(start.frame.minY - tradeArtwork.frame.maxY, 32,
                                 "Les actions doivent suivre l'illustration sans grand vide")
        XCTAssertGreaterThan(login.frame.minY, start.frame.maxY)

        start.tap()
        XCTAssertTrue(app.staticTexts["Créer un compte"].waitForExistence(timeout: 5))

        app.terminate()
        let loginApp = launchWelcome()
        loginApp.buttons["Se connecter"].tap()
        XCTAssertTrue(loginApp.staticTexts["Retrouvez votre espace COVI et les activités de votre commerce."]
            .waitForExistence(timeout: 5))
    }

    private func launchWelcome() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "welcome", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()
        XCTAssertTrue(app.buttons["Commencer"].waitForExistence(timeout: 15))
        return app
    }
}

@MainActor
final class WelcomeAccessibilityInteractionTests: XCTestCase {
    func testWelcomeActionsRemainReachableAtAccessibilityXXXL() {
        let app = XCUIApplication()
        app.launchArguments = [
            "--covi-diagnostic-scenario", "welcome", "--covi-diagnostic-interactive",
            "-AppleLanguages", "(fr)", "-AppleLocale", "fr_FR",
        ]
        app.launch()

        let logo = app.images["COVI, Commerce & Vie"]
        XCTAssertTrue(logo.waitForExistence(timeout: 15))
        XCTAssertGreaterThanOrEqual(logo.frame.minY, 0,
                                    "L'accueil XXXL doit s'ouvrir en haut, sans masquer la marque")
        XCTAssertTrue(app.staticTexts["Le système d’exploitation de votre commerce"]
            .waitForExistence(timeout: 5))
        let start = app.buttons["Commencer"]
        for _ in 0..<4 where !start.isHittable { app.swipeUp() }
        XCTAssertTrue(start.isHittable)
        start.tap()
        XCTAssertTrue(app.staticTexts["Créer un compte"].waitForExistence(timeout: 5))
    }
}
