//
//  BackgroundRefreshService.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import BackgroundTasks
import Foundation
import Observation

/// Registers, schedules, and handles an app refresh task using `BGTaskScheduler`.
///
/// The task identifier must also be listed under `BGTaskSchedulerPermittedIdentifiers` in
/// the Info.plist, and the `fetch` background mode must be enabled.
@Observable
final class BackgroundRefreshService {
    /// The shared instance, so the task can be registered while the app is launching.
    static let shared = BackgroundRefreshService()

    /// The identifier of the app refresh task.
    static let refreshIdentifier = "com.macplugins.NewSwiftUILearning.refresh"

    /// The `UserDefaults` key that stores the time of the last run.
    static let lastRunKey = "BackgroundRefreshService.lastRun"

    /// The `UserDefaults` key that stores the number of completed runs.
    static let runCountKey = "BackgroundRefreshService.runCount"

    /// The last time the refresh task completed, or `nil` if it has never run.
    var lastRun: Date?

    /// The number of times the refresh task has completed.
    var runCount = 0

    /// The number of task requests the system is currently holding for this app.
    var pendingCount = 0

    /// Whether the launch handler was successfully registered with the system.
    var registered = false

    /// The most recent error from scheduling a task request.
    var error: (any Error)?

    /// The store used to persist results between launches, including background launches.
    private let defaults: UserDefaults

    /// Creates a service that persists its results in the given defaults.
    ///
    /// - Parameter defaults: The store used to persist the last run time and run count.
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults

        lastRun = defaults.object(forKey: Self.lastRunKey) as? Date
        runCount = defaults.integer(forKey: Self.runCountKey)
    }

    /// Registers the launch handler for the refresh task.
    ///
    /// This must be called before the app finishes launching.
    func register() {
        registered = BGTaskScheduler.shared.register(forTaskWithIdentifier: Self.refreshIdentifier, using: nil) { task in
            Task {
                await self.handleRefresh(task: task)
            }
        }
    }

    /// Submits a request asking the system to run the refresh task no earlier than 15 minutes from now.
    func scheduleRefresh() {
        let request = BGAppRefreshTaskRequest(identifier: Self.refreshIdentifier)

        request.earliestBeginDate = Date(timeIntervalSinceNow: 15 * 60)

        do {
            try BGTaskScheduler.shared.submit(request)

            error = nil
        } catch {
            self.error = error
        }
    }

    /// Cancels any pending request for the refresh task.
    func cancelRefresh() async {
        BGTaskScheduler.shared.cancel(taskRequestWithIdentifier: Self.refreshIdentifier)

        await updatePendingCount()
    }

    /// Updates ``pendingCount`` from the requests the system currently holds.
    func updatePendingCount() async {
        let requests = await BGTaskScheduler.shared.pendingTaskRequests()

        pendingCount = requests.count
    }

    /// Runs the refresh work when the system launches the app for the task.
    ///
    /// - Parameter task: The task provided by the system.
    func handleRefresh(task: BGTask) async {
        // Schedule the next refresh before doing any work so the chain continues.
        scheduleRefresh()

        let work = Task {
            await performWork()
        }

        task.expirationHandler = {
            work.cancel()
        }

        let success = await work.value

        task.setTaskCompleted(success: success)
    }

    /// Performs the refresh work and records the result.
    ///
    /// - Returns: `true` if the work finished, `false` if it was cancelled.
    func performWork() async -> Bool {
        do {
            // Stands in for real work such as fetching new content.
            try await Task.sleep(for: .seconds(2))
        } catch {
            return false
        }

        lastRun = .now
        runCount += 1

        defaults.set(lastRun, forKey: Self.lastRunKey)
        defaults.set(runCount, forKey: Self.runCountKey)

        return true
    }
}
