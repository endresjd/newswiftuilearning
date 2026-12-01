//
//  BackgroundRefreshServiceTests.swift
//  NewSwiftUILearningTests
//
//  Created by Endres, John on 11/30/26.
//

import Foundation
import Testing

@testable import NewSwiftUILearning

@Suite("Background Refresh Service Tests")
struct BackgroundRefreshServiceTests {
    @Test("A new service has no recorded runs")
    @MainActor
    func initialState() throws {
        let defaults = try #require(UserDefaults(suiteName: "tests.\(UUID().uuidString)"))
        let service = BackgroundRefreshService(defaults: defaults)

        #expect(service.runCount == 0)
        #expect(service.lastRun == nil)
    }

    @Test("Performing work records the run")
    @MainActor
    func performWorkRecordsRun() async throws {
        let defaults = try #require(UserDefaults(suiteName: "tests.\(UUID().uuidString)"))
        let service = BackgroundRefreshService(defaults: defaults)

        let success = await service.performWork()

        #expect(success)
        #expect(service.runCount == 1)
        #expect(service.lastRun != nil)
    }

    @Test("Recorded runs are restored by a new service")
    @MainActor
    func runsArePersisted() async throws {
        let defaults = try #require(UserDefaults(suiteName: "tests.\(UUID().uuidString)"))
        let service = BackgroundRefreshService(defaults: defaults)

        _ = await service.performWork()

        let restored = BackgroundRefreshService(defaults: defaults)

        #expect(restored.runCount == 1)
        #expect(restored.lastRun == service.lastRun)
    }

    @Test("Cancelling the work reports failure and records nothing")
    @MainActor
    func cancelledWorkIsNotRecorded() async throws {
        let defaults = try #require(UserDefaults(suiteName: "tests.\(UUID().uuidString)"))
        let service = BackgroundRefreshService(defaults: defaults)

        let work = Task {
            await service.performWork()
        }

        work.cancel()

        let success = await work.value

        #expect(!success)
        #expect(service.runCount == 0)
    }
}
