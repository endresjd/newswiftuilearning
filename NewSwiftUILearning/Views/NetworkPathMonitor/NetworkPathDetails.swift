//
//  NetworkPathDetails.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import Network
import SwiftUI

/// Displays the properties of a network path as list sections.
struct NetworkPathDetails: View {
    /// The path whose properties are displayed.
    let path: NWPath

    /// The number of path updates received so far.
    let updateCount: Int

    /// The names of the interface types currently available, or "None" when there are no interfaces.
    var interfaceNames: String {
        let names = path.availableInterfaces.map { interface in
            String(describing: interface.type)
        }

        if names.isEmpty {
            return "None"
        }

        return names.joined(separator: ", ")
    }

    var body: some View {
        Section("Path") {
            LabeledContent("Status", value: String(describing: path.status))
            LabeledContent("Interfaces", value: interfaceNames)
            LabeledContent("Updates received", value: updateCount.formatted())
        }

        Section("Characteristics") {
            LabeledContent("Expensive", value: yesNo(path.isExpensive))
            LabeledContent("Constrained", value: yesNo(path.isConstrained))
            LabeledContent("Supports IPv4", value: yesNo(path.supportsIPv4))
            LabeledContent("Supports IPv6", value: yesNo(path.supportsIPv6))
            LabeledContent("Supports DNS", value: yesNo(path.supportsDNS))
        }
    }

    /// Converts a boolean into text suitable for display.
    ///
    /// - Parameter value: The value to convert.
    /// - Returns: "Yes" when the value is `true`, otherwise "No".
    func yesNo(_ value: Bool) -> String {
        value ? "Yes" : "No"
    }
}

#Preview {
    List {
        NetworkPathDetails(path: NWPathMonitor().currentPath, updateCount: 1)
    }
}
