//
//  NetworkPathMonitorModel.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import Network
import Observation

/// Observes the device's network path and publishes the most recent values.
@Observable
final class NetworkPathMonitorModel {
    /// The most recent path reported by the system, or `nil` until the first update arrives.
    var path: NWPath?

    /// The number of path updates received since monitoring started.
    var updateCount = 0

    /// Monitors network path changes until the calling task is cancelled.
    func startMonitoring() async {
        let monitor = NWPathMonitor()

        for await newPath in monitor {
            path = newPath
            updateCount += 1
        }
    }
}
