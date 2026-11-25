//
//  OwnershipExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows what `UniqueBox`, `Ref`, and `MutableRef` do by running `OwnershipDemo` and listing each step.
///
/// The interesting part is in `OwnershipDemo`, where the comments explain the ownership rules.
///
/// - Experiment: In `OwnershipDemo.uniqueBoxLines()`, use `box` after `let movedBox = box` and see the
///   compiler reject it.
/// - SeeAlso: [UniqueBox, Ref, and MutableRef](https://livsycode.com/swift/uniquebox-ref-and-mutableref-in-swift-6-4)
@available(iOS 27, *)
struct OwnershipExample: View {
    var body: some View {
        Form {
            Section("UniqueBox - one owner, value on the heap") {
                ForEach(OwnershipDemo.uniqueBoxLines(), id: \.self) { line in
                    Text(line)
                }
            }

            Section("Ref - borrowed, read-only") {
                ForEach(OwnershipDemo.refLines(), id: \.self) { line in
                    Text(line)
                }
            }

            Section("MutableRef - borrowed, read and write") {
                ForEach(OwnershipDemo.mutableRefLines(), id: \.self) { line in
                    Text(line)
                }
            }
        }
    }
}

@available(iOS 27, *)
#Preview {
    OwnershipExample()
}
