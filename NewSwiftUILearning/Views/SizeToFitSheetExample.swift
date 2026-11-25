//
//  SizeToFitSheetExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import SwiftUI

/// A marker type that selects a sheet detent sized to the height of its content.
///
/// Pass ``sizeToFit`` to `presentationDetents(_:additional:)` to make a sheet exactly as tall as its content.
enum SizeToFitPresentationDetent {
    /// Sizes the sheet to the measured height of its content.
    case sizeToFit
}

/// A view modifier that sizes a sheet to fit its content.
///
/// The modifier measures the height of the content with `onGeometryChange` and
/// applies it as a custom presentation detent. Any additional detents are
/// merged with the measured one, which lets the user expand the sheet.
struct SizeToFitModifier: ViewModifier {
    /// Extra detents offered alongside the size-to-fit detent.
    let additional: Set<PresentationDetent>

    /// The most recently measured height of the content.
    @State private var contentHeight = 0.0

    func body(content: Content) -> some View {
        content
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { height in
                contentHeight = height
            }
            .presentationDetents(Set([.height(contentHeight)]).union(additional))
    }
}

extension View {
    /// Sets the sheet detent to fit its content height.
    ///
    /// Apply this to the root view of the sheet's content.
    ///
    /// ```swift
    /// .sheet(isPresented: $showing) {
    ///     Text("Hello")
    ///         .padding()
    ///         .presentationDetents(.sizeToFit, additional: [.large])
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - detent: The size-to-fit detent selector.
    ///   - additional: Extra detents the sheet can also be resized to. The default is an empty set.
    /// - Returns: A view whose enclosing sheet is sized to fit the view's content.
    func presentationDetents(
        _ detent: SizeToFitPresentationDetent,
        additional: Set<PresentationDetent> = []
    ) -> some View {
        modifier(SizeToFitModifier(additional: additional))
    }
}

/// An example that presents sheets sized to fit their content.
///
/// One sheet is exactly as tall as its content. The other starts at its
/// content height and can also be dragged to the large detent.
///
/// - SeeAlso: [Making a SwiftUI sheet automatically size to fit its content](https://danielsaidi.com/blog/2026/05/22/making-a-swiftui-sheet-automatically-size-to-fit-its-content)
struct SizeToFitSheetExample: View {
    /// Whether the sheet that only fits its content is showing.
    @State private var showingFitSheet = false

    /// Whether the sheet that fits its content and can expand to large is showing.
    @State private var showingExpandableSheet = false

    var body: some View {
        VStack(spacing: 20) {
            Button("Size to Fit Sheet") {
                showingFitSheet = true
            }

            Button("Size to Fit or Large Sheet") {
                showingExpandableSheet = true
            }
        }
        .sheet(isPresented: $showingFitSheet) {
            VStack(spacing: 12) {
                Text("Size to Fit")
                    .font(.headline)

                Text("This sheet is exactly as tall as its content.")

                Button("Dismiss") {
                    showingFitSheet = false
                }
            }
            .padding()
            .presentationDetents(.sizeToFit)
        }
        .sheet(isPresented: $showingExpandableSheet) {
            VStack(spacing: 12) {
                Text("Size to Fit or Large")
                    .font(.headline)

                Text("This sheet starts at its content height and can be dragged to large.")

                Button("Dismiss") {
                    showingExpandableSheet = false
                }
            }
            .padding()
            .presentationDetents(.sizeToFit, additional: [.large])
        }
    }
}

#Preview {
    SizeToFitSheetExample()
}
