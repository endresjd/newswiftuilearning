//
//  KeychainService.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 11/25/26.
//

import Foundation
import Security

/// Stores, reads, updates, and deletes passwords with the Keychain Services API.
///
/// Keychain Services is a C API built around four functions that all take a dictionary describing the
/// item you mean:
/// - `SecItemAdd` creates an item.
/// - `SecItemCopyMatching` finds items.
/// - `SecItemUpdate` changes the attributes or secret of items that match a query.
/// - `SecItemDelete` removes items that match a query.
///
/// This type uses generic passwords (`kSecClassGenericPassword`). A generic password is identified by
/// the combination of its service and its account, so those two values act as the primary key.
/// The service is injected so that tests and examples can use their own namespace.
///
/// Every function returns an `OSStatus`. `errSecSuccess` means it worked, and anything else is thrown
/// as an `NSError` in `NSOSStatusErrorDomain` so the original status code is preserved.
///
/// - SeeAlso: [Keychain items](https://developer.apple.com/documentation/security/keychain-items)
/// - SeeAlso: [Adding a password to the keychain](https://developer.apple.com/documentation/security/adding-a-password-to-the-keychain)
struct KeychainService {
    /// The service name that groups every item this instance manages, usually the bundle identifier.
    let service: String

    /// Creates the query that identifies one password.
    ///
    /// The same dictionary is reused to find, update, and delete the item, and extended with
    /// additional keys when adding it.
    ///
    /// - Parameter account: The account the password belongs to, such as a user name.
    /// - Returns: A dictionary with the class, service, and account of the item.
    func baseQuery(account: String) -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]
    }

    /// Converts a keychain status code into an error that keeps the code and the system's message.
    ///
    /// - Parameter status: The status returned by a Keychain Services function.
    /// - Returns: An error whose `code` is the status.
    func error(for status: OSStatus) -> NSError {
        let message = SecCopyErrorMessageString(status, nil) as String? ?? "Keychain error \(status)"

        return NSError(
            domain: NSOSStatusErrorDomain,
            code: Int(status),
            userInfo: [NSLocalizedDescriptionKey: message]
        )
    }

    /// Adds a new password to the keychain.
    ///
    /// Adding an item that already exists fails with `errSecDuplicateItem`. Use `update(password:account:)`
    /// or `set(password:account:)` to change an existing item.
    ///
    /// - Parameters:
    ///   - password: The secret to store.
    ///   - account: The account the password belongs to.
    /// - Throws: An `NSError` whose code is the `OSStatus` from `SecItemAdd`.
    func save(password: String, account: String) throws {
        var query = baseQuery(account: account)

        // The secret itself is stored as data.
        query[kSecValueData as String] = Data(password.utf8)

        // The item can be read only while the device is unlocked, and it is never copied to
        // another device through backups or iCloud Keychain.
        query[kSecAttrAccessible as String] = kSecAttrAccessibleWhenUnlockedThisDeviceOnly

        let status = SecItemAdd(query as CFDictionary, nil)

        guard status == errSecSuccess else {
            throw error(for: status)
        }
    }

    /// Reads a password from the keychain.
    ///
    /// - Parameter account: The account the password belongs to.
    /// - Returns: The stored password, or `nil` if no item exists for the account.
    /// - Throws: An `NSError` whose code is the `OSStatus` from `SecItemCopyMatching`.
    func password(account: String) throws -> String? {
        var query = baseQuery(account: account)

        // Ask for the secret as data, and for at most one match.
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne

        var result: CFTypeRef?

        let status = SecItemCopyMatching(query as CFDictionary, &result)

        // Not finding an item is an expected outcome, not a failure.
        if status == errSecItemNotFound {
            return nil
        }

        guard status == errSecSuccess else {
            throw error(for: status)
        }

        guard let data = result as? Data else {
            return nil
        }

        return String(data: data, encoding: .utf8)
    }

    /// Replaces the password of an existing keychain item.
    ///
    /// - Parameters:
    ///   - password: The new secret.
    ///   - account: The account the password belongs to.
    /// - Throws: An `NSError` whose code is the `OSStatus` from `SecItemUpdate`, such as
    ///   `errSecItemNotFound` when the item does not exist.
    func update(password: String, account: String) throws {
        let query = baseQuery(account: account)

        // Only the keys in this dictionary change. Everything else about the item stays the same.
        let attributes: [String: Any] = [kSecValueData as String: Data(password.utf8)]

        let status = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)

        guard status == errSecSuccess else {
            throw error(for: status)
        }
    }

    /// Stores a password, creating the item or replacing the existing one.
    ///
    /// This is the usual add-or-update pattern: try to add, and fall back to an update when the item exists.
    ///
    /// - Parameters:
    ///   - password: The secret to store.
    ///   - account: The account the password belongs to.
    /// - Throws: An `NSError` for any failure other than a duplicate item.
    func set(password: String, account: String) throws {
        do {
            try save(password: password, account: account)
        } catch let saveError as NSError where saveError.code == Int(errSecDuplicateItem) {
            try update(password: password, account: account)
        }
    }

    /// Deletes a password from the keychain.
    ///
    /// Deleting an item that does not exist is not treated as an error, so the call can be repeated safely.
    ///
    /// - Parameter account: The account the password belongs to.
    /// - Throws: An `NSError` whose code is the `OSStatus` from `SecItemDelete`.
    func delete(account: String) throws {
        let query = baseQuery(account: account)

        let status = SecItemDelete(query as CFDictionary)

        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw error(for: status)
        }
    }

    /// Lists the accounts that have a password stored under this service.
    ///
    /// - Returns: The account names, sorted alphabetically.
    /// - Throws: An `NSError` whose code is the `OSStatus` from `SecItemCopyMatching`.
    func accounts() throws -> [String] {
        // Leave out the account so every item for the service matches.
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecReturnAttributes as String: true,
            kSecMatchLimit as String: kSecMatchLimitAll,
        ]

        var result: CFTypeRef?

        let status = SecItemCopyMatching(query as CFDictionary, &result)

        if status == errSecItemNotFound {
            return []
        }

        guard status == errSecSuccess else {
            throw error(for: status)
        }

        guard let items = result as? [[String: Any]] else {
            return []
        }

        let names = items.compactMap { item in
            item[kSecAttrAccount as String] as? String
        }

        return names.sorted()
    }
}
