import XCTest

final class ShowTests: AppTestCase {
    /// Uses the live API and the buttons of the remote.
    func testOpensAShow() throws {
        waitFor(app.staticTexts["Popular Shows"], timeout: 30)
        let shows = app.buttons
        waitFor(shows.firstMatch, timeout: 40)
        sleep(12) // the posters load on their own
        XCUIRemote.shared.press(.right)
        sleep(2)
        try screenshot("shows")

        XCUIRemote.shared.press(.select)
        waitFor(app.staticTexts["Data from TVmaze.com"])
        sleep(5)
        try screenshot("show")

        XCUIRemote.shared.press(.menu)
        waitFor(app.staticTexts["Popular Shows"])
    }
}
