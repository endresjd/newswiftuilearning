//
//  KeychainExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import SwiftUI

/// Shows how to store, read, update, and delete passwords with `KeychainService`.
///
/// Each button maps to one Keychain Services function, and the result of the last action is shown
/// below the buttons. Try these to see the different `OSStatus` results:
/// 1. Tap Add twice for the same account to get a duplicate item error.
/// 2. Tap Update for an account that was never added to get an item not found error.
/// 3. Tap Add or Update to store a password whether or not the account exists.
///
/// The items live in the keychain, not in the app's state, so they remain after the app is relaunched.
///
/// - SeeAlso: [Keychain items](https://developer.apple.com/documentation/security/keychain-items)
struct KeychainExample: View {
    /// The account name to use for the next action.
    @State private var account = "demo@example.com"

    /// The password to store with the next add or update.
    @State private var password = "correct horse battery staple"

    /// A description of what the last action did.
    @State private var message = "Nothing has been done yet."

    /// The accounts currently stored in the keychain for this example.
    @State private var accounts: [String] = []

    /// The keychain wrapper, using a service name that is unique to this example.
    private let keychain = KeychainService(service: "NewSwiftUILearning.KeychainExample")

    var body: some View {
        Form {
            Section("Item") {
                TextField("Account", text: $account)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                SecureField("Password", text: $password)
            }

            Section("Actions") {
                Button("Add (SecItemAdd)") {
                    perform("Added \(account)") {
                        try keychain.save(password: password, account: account)
                    }
                }

                Button("Read (SecItemCopyMatching)") {
                    read()
                }

                Button("Update (SecItemUpdate)") {
                    perform("Updated \(account)") {
                        try keychain.update(password: password, account: account)
                    }
                }

                Button("Add or Update") {
                    perform("Stored \(account)") {
                        try keychain.set(password: password, account: account)
                    }
                }

                Button("Delete (SecItemDelete)", role: .destructive) {
                    perform("Deleted \(account)") {
                        try keychain.delete(account: account)
                    }
                }
            }

            Section("Result") {
                Text(message)
            }

            Section("Stored accounts") {
                ForEach(accounts, id: \.self) { storedAccount in
                    Text(storedAccount)
                }
            }
        }
        .task {
            refreshAccounts()
        }
    }

    /// Runs a keychain action, then reports the outcome and refreshes the list of accounts.
    ///
    /// - Parameters:
    ///   - success: The message to show when the action succeeds.
    ///   - action: The keychain operation to run.
    private func perform(_ success: String, action: () throws -> Void) {
        do {
            try action()

            message = success
        } catch {
            message = "Failed: \(error.localizedDescription)"
        }

        refreshAccounts()
    }

    /// Reads the password for the current account and reports it.
    private func read() {
        do {
            if let storedPassword = try keychain.password(account: account) {
                message = "Read \"\(storedPassword)\" for \(account)"
            } else {
                message = "No item exists for \(account)"
            }
        } catch {
            message = "Failed: \(error.localizedDescription)"
        }
    }

    /// Reloads the list of accounts stored for this example.
    private func refreshAccounts() {
        accounts = (try? keychain.accounts()) ?? []
    }
}

#Preview {
    KeychainExample()
}
