//
//  SFSymbolsExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/30/26.
//

import SwiftUI

/// Shows common ways to display and animate SF Symbols.
///
/// Covers sizing a symbol with fonts, variable values that fill a symbol based on a number,
/// rendering modes, and symbol effects including content transitions between two symbols.
struct SFSymbolsExample: View {
    /// The variable value, from 0 to 1, used to fill the symbol.
    @State private var level = 0.5

    /// The progress value, from 0 to 1, used to draw the progress symbol.
    @State private var progress = 0.5

    /// Whether the favorite symbol is filled in.
    @State private var favorite = false

    /// Incremented each time the bounce button is tapped to trigger the effect.
    @State private var bounceCount = 0

    /// Whether the pulse effect is running.
    @State private var pulsing = false

    /// To illustrate the signature transition.
    @State private var signatureShown = false

    /// To show magic replace.
    @State private var magicReplace = false

    /// Whether the symbol for the Draw Off transition is in the view tree.
    @State private var drawOffShown = true

    var body: some View {
        Form {
            Section("Draw Off transition") {
                if #available(iOS 26, *) {
                    ZStack {
                        // The image only exists in the view tree while drawOffShown is true.
                        // Removing it plays the Draw Off effect, which erases the symbol's paths
                        // as if hand-drawn.
                        if drawOffShown {
                            Image(systemName: "lightbulb.slash.fill")
                                .font(.system(size: 64))
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(.red, .gray)
                                // Animates the symbol out by erasing its paths (iOS 26+).
                                .transition(.symbolEffect(.drawOff))
                        }
                    }
                    // Keeps the row height constant so the form does not jump when the symbol
                    // appears or disappears.
                    .frame(maxWidth: .infinity, minHeight: 80)

                    // The state change must be wrapped in withAnimation, otherwise the transition does not play.
                    Button(drawOffShown ? "Hide" : "Show") {
                        withAnimation {
                            drawOffShown.toggle()
                        }
                    }
                } else {
                    FutureFeatureView()
                }
            }

            Section("Progress draw") {
                if #available(iOS 26, *) {
                    // Variable draw strokes the symbol's path in proportion to the progress value.
                    Image(systemName: "arrow.down.circle", variableValue: progress)
                        .font(.system(size: 64))
                        .symbolVariableValueMode(.draw)
                        .frame(maxWidth: .infinity)

                    Slider(value: $progress, in: 0...1)
                } else {
                    FutureFeatureView()
                }
            }

            Section("Magic Replace") {
                if #available(iOS 26, *) {
                    Image(systemName: magicReplace ? "plus.circle.fill" : "checkmark.circle.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.red)
                        .contentTransition (
                            .symbolEffect (
                                .replace.magic(fallback: .downUp.byLayer), options: .nonRepeating
                            )
                        )

                    Button("Toggle") {
                        magicReplace.toggle()
                    }
                } else {
                    FutureFeatureView()
                }
            }

            Section("Draw On transition") {
                if #available(iOS 26, *) {
                    ZStack {
                        // The image only exists in the view tree while signatureShown is true.
                        // Inserting it plays the Draw On effect forward, and removing it plays
                        // the effect in reverse.
                        if signatureShown {
                            // Loads the handwritten-signature SF Symbol, which includes draw data.
                            Image(systemName: "signature")
                                // Sizes the symbol like text at a fixed 64 pt. This does not follow Dynamic Type.
                                .font(.system(size: 64))
                                // Draws each symbol layer in its own style instead of a single color.
                                .symbolRenderingMode(.palette)
                                // The primary layer is blue and the secondary layer uses the primary label color.
                                // Palette mode needs at least two styles to show both layers.
                                .foregroundStyle(.blue, .primary)
                                // Animates the symbol in and out by stroking its paths as if hand-drawn (iOS 26+).
                                .transition(.symbolEffect(.drawOn))
                        }
                    }
                    // Keeps the row height constant so the form does not jump when the symbol
                    // appears or disappears.
                    .frame(maxWidth: .infinity, minHeight: 80)

                    // The state change must be wrapped in withAnimation, otherwise the transition does not play.
                    Button(signatureShown ? "Hide" : "Show") {
                        withAnimation {
                            signatureShown.toggle()
                        }
                    }
                } else {
                    FutureFeatureView()
                }
            }

            Section("Sizing with fonts") {
                HStack {
                    Image(systemName: "star.fill")
                        .font(.caption)

                    Image(systemName: "star.fill")
                        .font(.title)

                    Image(systemName: "star.fill")
                        .font(.largeTitle)
                        .fontWeight(.black)
                }
                .foregroundStyle(.yellow)
            }

            Section("Variable value") {
                Image(systemName: "speaker.wave.3", variableValue: level)
                    .font(.largeTitle)

                Slider(value: $level, in: 0...1)
            }

            Section("Rendering modes") {
                HStack {
                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.monochrome)

                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.hierarchical)

                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.gray, .yellow, .blue)

                    Image(systemName: "cloud.sun.rain.fill")
                        .symbolRenderingMode(.multicolor)
                }
                .font(.largeTitle)
            }

            Section("Symbol effects") {
                Button {
                    bounceCount += 1
                } label: {
                    Label("Bounce", systemImage: "bell.fill")
                        .symbolEffect(.bounce, value: bounceCount)
                }

                Toggle(isOn: $pulsing) {
                    Label("Pulse", systemImage: "heart.fill")
                        .symbolEffect(.pulse, isActive: pulsing)
                }

                Button {
                    favorite.toggle()
                } label: {
                    Label("Favorite", systemImage: favorite ? "star.fill" : "star")
                        .contentTransition(.symbolEffect(.replace))
                }
            }
        }
    }
}

#Preview {
    SFSymbolsExample()
}
