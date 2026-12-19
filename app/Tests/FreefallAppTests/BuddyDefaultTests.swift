import Foundation
import Testing
@testable import FreefallApp

/// The buddy (the icon that follows the cursor) is opt-in: hidden on a fresh
/// install, shown only after "Show the buddy" is turned on.
@MainActor
@Suite struct BuddyDefaultTests {
    func store() -> UserDefaults {
        let suite = "ai.freefall.app.buddy-default-tests"
        let d = UserDefaults(suiteName: suite)!
        d.removePersistentDomain(forName: suite)
        return d
    }

    @Test func aFreshInstallHidesTheBuddy() {
        let s = AppState(store: store())
        #expect(s.showBuddy == false)
        #expect(s.overlay.model.visible == false)
    }

    @Test func turningItOnShowsItAndPersists() {
        let d = store()
        let s = AppState(store: d)
        s.showBuddy = true
        #expect(s.overlay.model.visible == true)
        #expect(d.object(forKey: "showBuddy") as? Bool == true)
        let again = AppState(store: d)
        #expect(again.showBuddy == true)
    }

    @Test func anExistingTrueStaysTrue() {
        let d = store()
        d.set(true, forKey: "showBuddy")
        #expect(AppState(store: d).showBuddy == true)
    }
}
