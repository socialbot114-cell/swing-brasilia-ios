import XCTest
@testable import SwingBrasilia

final class SafetyChecklistStoreTests: XCTestCase {

    func testChecklistStartsEmptyAndPersistsLocally() {
        let suite = "SafetyChecklistStoreTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        defaults.removePersistentDomain(forName: suite)
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = SafetyChecklistStore(defaults: defaults)
        XCTAssertEqual(store.completedCount, 0)

        store.setCompleted(true, for: .privacy)

        let reloaded = SafetyChecklistStore(defaults: defaults)
        XCTAssertTrue(reloaded.isCompleted(.privacy))
        XCTAssertEqual(reloaded.completedCount, 1)
    }

    func testClearRemovesAllLocalChecklistMarks() {
        let suite = "SafetyChecklistStoreTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        defaults.removePersistentDomain(forName: suite)
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = SafetyChecklistStore(defaults: defaults)
        store.setCompleted(true, for: .source)
        store.setCompleted(true, for: .returnPlan)

        store.clear()

        let reloaded = SafetyChecklistStore(defaults: defaults)
        XCTAssertEqual(reloaded.completedCount, 0)
        XCTAssertFalse(reloaded.isCompleted(.source))
        XCTAssertFalse(reloaded.isCompleted(.returnPlan))
    }
}
