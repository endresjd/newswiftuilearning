//
//  BackgroundTaskExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import SwiftUI

/// Demonstrates scheduling and observing an app refresh task with `BGTaskScheduler`.
struct BackgroundTaskExample: View {
    /// The service that registers, schedules, and runs the refresh task.
    @State private var service = BackgroundRefreshService.shared

    var body: some View {
        List {
            Section("Task") {
                LabeledContent("Identifier", value: BackgroundRefreshService.refreshIdentifier)
                LabeledContent("Registered", value: service.registered ? "Yes" : "No")
                LabeledContent("Pending requests", value: service.pendingCount.formatted())
            }

            Section("History") {
                LabeledContent("Runs", value: service.runCount.formatted())
                LabeledContent("Last run", value: service.lastRun?.formatted(date: .abbreviated, time: .standard) ?? "Never")
            }

            if let error = service.error {
                Section("Error") {
                    Text(error.localizedDescription)
                        .foregroundStyle(.red)
                }
            }

            Section {
                Button("Schedule Refresh") {
                    service.scheduleRefresh()

                    Task {
                        await service.updatePendingCount()
                    }
                }

                Button("Cancel Refresh", role: .destructive) {
                    Task {
                        await service.cancelRefresh()
                    }
                }
            } footer: {
                Text(
                    "The system decides when the task runs, and it does not run in the simulator. "
                        + "To test on a device, schedule a refresh, pause in the debugger, and run: "
                        + "e -l objc -- (void)[[BGTaskScheduler sharedScheduler] "
                        + "_simulateLaunchForTaskWithIdentifier:@\"\(BackgroundRefreshService.refreshIdentifier)\"]"
                )
            }
        }
        .navigationTitle("BGTaskScheduler")
        .task {
            await service.updatePendingCount()
        }
    }
}

#Preview {
    NavigationStack {
        BackgroundTaskExample()
    }
}
