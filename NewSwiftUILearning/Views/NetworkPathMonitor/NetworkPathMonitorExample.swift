//
//  NetworkPathMonitorExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import SwiftUI

/// Demonstrates using `NWPathMonitor` as an async sequence to track network connectivity.
struct NetworkPathMonitorExample: View {
    /// The model that receives path updates from the system.
    @State private var model = NetworkPathMonitorModel()

    var body: some View {
        List {
            if let path = model.path {
                NetworkPathDetails(path: path, updateCount: model.updateCount)
            } else {
                ContentUnavailableView("Waiting for the first path update", systemImage: "network")
            }
        }
        .navigationTitle("NWPathMonitor")
        .task {
            await model.startMonitoring()
        }
    }
}

#Preview {
    NavigationStack {
        NetworkPathMonitorExample()
    }
}
