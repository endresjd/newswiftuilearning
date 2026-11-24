//
//  FoundationModelsExample.swift
//  NewSwiftUILearning
//
//  Created by John Endres on 11/24/26.
//

import FoundationModels
import SwiftUI

/// Shows how to use the on-device language model in the FoundationModels framework (iOS 26).
///
/// The view demonstrates the basic steps of using the framework.
///
/// - Availability: `SystemLanguageModel.default.availability` reports whether the model can be used. It can be
///   unavailable because the device does not support Apple Intelligence, Apple Intelligence is turned off, or
///   the model is still downloading, so always check before creating a session.
/// - Session: A `LanguageModelSession` holds the conversation. Its `instructions` tell the model how to behave
///   for every prompt in the session.
/// - Text: `streamResponse(to:)` returns a stream of snapshots, each holding the text generated so far, so the
///   answer can appear as it is written instead of after a long wait.
/// - Structured: `streamResponse(to:generating:)` asks for a `@Generable` type, here `RecipeIdea`. The model
///   fills in the fields of the type, and each snapshot is a `PartiallyGenerated` version whose properties are
///   optional until the model has written them.
@available(iOS 26, *)
struct FoundationModelsExample: View {
    /// The kind of response requested from the model.
    enum Mode: String, CaseIterable {
        /// A free-form text answer.
        case text = "Text"

        /// A `RecipeIdea` filled in with guided generation.
        case structured = "Structured"
    }

    /// The prompt sent to the model.
    @State private var prompt = "A quick weeknight dinner using chickpeas"

    /// The kind of response to request.
    @State private var mode = Mode.text

    /// The text generated so far in text mode.
    @State private var text = ""

    /// The recipe generated so far in structured mode.
    @State private var recipe: RecipeIdea.PartiallyGenerated?

    /// Whether the model is currently generating a response.
    @State private var generating = false

    /// The message of the last error thrown by the model.
    @State private var errorMessage: String?

    /// Whether the error alert is showing.
    @State private var showingError = false

    /// The system language model used by the example.
    private let model = SystemLanguageModel.default

    var body: some View {
        Form {
            if case .unavailable(let reason) = model.availability {
                Section("Model") {
                    Text("The on-device model is unavailable: \(String(describing: reason))")
                }
            }

            Section("Prompt") {
                TextField("Prompt", text: $prompt, axis: .vertical)

                Picker("Response", selection: $mode) {
                    ForEach(Mode.allCases, id: \.self) { mode in
                        Text(mode.rawValue)
                    }
                }
                .pickerStyle(.segmented)

                Button("Generate") {
                    Task {
                        await generate()
                    }
                }
                .disabled(generating || model.availability != .available || prompt.isEmpty)
            }

            Section("Response") {
                if mode == .text {
                    Text(text)
                } else if let recipe {
                    LabeledContent("Name", value: recipe.name ?? "")
                    LabeledContent("Summary", value: recipe.summary ?? "")

                    ForEach(recipe.ingredients ?? [], id: \.self) { ingredient in
                        Text(ingredient)
                    }
                }

                if generating {
                    ProgressView()
                }
            }
        }
        .alert("Error", isPresented: $showingError, presenting: errorMessage) { _ in
            Button("OK", role: .cancel) {
            }
        } message: { message in
            Text(message)
        }
    }

    /// Sends the prompt to the model and shows the response as it is streamed back.
    func generate() async {
        generating = true
        text = ""
        recipe = nil

        defer {
            generating = false
        }

        // A new session is created for each request so earlier answers do not affect the next one.
        let session = LanguageModelSession(instructions: "You are a helpful cooking assistant. Keep answers brief.")

        do {
            switch mode {
            case .text:
                let stream = session.streamResponse(to: prompt)

                for try await snapshot in stream {
                    text = snapshot.content
                }
            case .structured:
                let stream = session.streamResponse(to: prompt, generating: RecipeIdea.self)

                for try await snapshot in stream {
                    recipe = snapshot.content
                }
            }
        } catch {
            errorMessage = error.localizedDescription
            showingError = true
        }
    }
}

@available(iOS 26, *)
#Preview {
    FoundationModelsExample()
}
