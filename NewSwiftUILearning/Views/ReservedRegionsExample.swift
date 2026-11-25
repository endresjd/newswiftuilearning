//
//  ReservedRegionsExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to read `ReservedRegion` values from a `GeometryProxy`.
///
/// A reserved region is an area of a view's coordinate space that something else reserves, such as the
/// device hardware.  `GeometryProxy.reservedRegions(kind:options:layoutDirectionBehavior:)` returns the
/// regions that intersect the view.  Each region describes a frame, margins, an active state and an identifier.
/// 1. `.occlusion` - An area where an element, such as the Dynamic Island, a camera or window controls,
///    covers content.  Drawn in red.
/// 2. `.division` - An area where content splits into separate regions, such as the fold of a hinge.
///    Drawn in blue.
///
/// - Remark: Regions are mirrored for right-to-left layouts unless `layoutDirectionBehavior` is `.fixed`.
/// - Experiment: Run on an iPhone Duo simulator in Device Hub and change the hinge pose.  Devices without
///   reserved regions show an empty result.
/// - Requires: iOS 27.1
@available(iOS 27.1, *)
struct ReservedRegionsExample: View {
    /// Whether regions that are not currently active are included in the results.
    @State private var includeInactive = false

    var body: some View {
        VStack {
            Toggle("Include inactive regions", isOn: $includeInactive)
                .padding()

            GeometryReader { proxy in
                let options: ReservedRegion.QueryOptions = includeInactive ? .includeInactive : []
                let occlusions = proxy.reservedRegions(kind: .occlusion, options: options)
                let divisions = proxy.reservedRegions(kind: .division, options: options)

                ZStack(alignment: .topLeading) {
                    ForEach(occlusions, id: \.id) { region in
                        Rectangle()
                            .fill(.red.opacity(0.4))
                            .frame(width: region.frame.width, height: region.frame.height)
                            .offset(x: region.frame.minX, y: region.frame.minY)
                    }

                    ForEach(divisions, id: \.id) { region in
                        Rectangle()
                            .fill(.blue.opacity(0.4))
                            .frame(width: region.frame.width, height: region.frame.height)
                            .offset(x: region.frame.minX, y: region.frame.minY)
                    }

                    VStack {
                        Text("Occlusion regions: \(occlusions.count)")

                        Text("Division regions: \(divisions.count)")

                        if occlusions.isEmpty && divisions.isEmpty {
                            Text("No reserved regions intersect this view.")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
    }
}

@available(iOS 27.1, *)
#Preview {
    ReservedRegionsExample()
}
