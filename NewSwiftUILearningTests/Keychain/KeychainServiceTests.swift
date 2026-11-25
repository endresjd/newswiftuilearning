//
//  KeychainServiceTests.swift
//  NewSwiftUILearningTests
//
//  Created by Endres, John on 11/25/26.
//

import Foundation
import Security
import Testing

@testable import NewSwiftUILearning

@Suite("Keychain Service Tests")
struct KeychainServiceTests {
    @Test("Saved password can be read back")
    @MainActor
    func saveAndRead() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        defer {
            try? keychain.delete(account: "ada")
        }

        try keychain.save(password: "secret", account: "ada")

        let password = try keychain.password(account: "ada")

        #expect(password == "secret")
    }

    @Test("Reading a missing account returns nil")
    @MainActor
    func readMissing() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        let password = try keychain.password(account: "nobody")

        #expect(password == nil)
    }

    @Test("Saving the same account twice throws a duplicate item error")
    @MainActor
    func saveDuplicate() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        defer {
            try? keychain.delete(account: "ada")
        }

        try keychain.save(password: "first", account: "ada")

        let thrown = #expect(throws: NSError.self) {
            try keychain.save(password: "second", account: "ada")
        }

        #expect(thrown?.code == Int(errSecDuplicateItem))
    }

    @Test("Update replaces the stored password")
    @MainActor
    func update() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        defer {
            try? keychain.delete(account: "ada")
        }

        try keychain.save(password: "first", account: "ada")
        try keychain.update(password: "second", account: "ada")

        let password = try keychain.password(account: "ada")

        #expect(password == "second")
    }

    @Test("Update of a missing account throws an item not found error")
    @MainActor
    func updateMissing() {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        let thrown = #expect(throws: NSError.self) {
            try keychain.update(password: "secret", account: "nobody")
        }

        #expect(thrown?.code == Int(errSecItemNotFound))
    }

    @Test("Set creates a missing item and replaces an existing one")
    @MainActor
    func set() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        defer {
            try? keychain.delete(account: "ada")
        }

        try keychain.set(password: "first", account: "ada")

        let created = try keychain.password(account: "ada")

        try keychain.set(password: "second", account: "ada")

        let replaced = try keychain.password(account: "ada")

        #expect(created == "first")
        #expect(replaced == "second")
    }

    @Test("Delete removes the item and can be repeated")
    @MainActor
    func delete() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        try keychain.save(password: "secret", account: "ada")
        try keychain.delete(account: "ada")
        try keychain.delete(account: "ada")

        let password = try keychain.password(account: "ada")

        #expect(password == nil)
    }

    @Test("Accounts lists every account for the service in order")
    @MainActor
    func accounts() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        defer {
            try? keychain.delete(account: "grace")
            try? keychain.delete(account: "ada")
        }

        try keychain.save(password: "one", account: "grace")
        try keychain.save(password: "two", account: "ada")

        let accounts = try keychain.accounts()

        #expect(accounts == ["ada", "grace"])
    }

    @Test("Accounts is empty when nothing is stored")
    @MainActor
    func accountsEmpty() throws {
        let keychain = KeychainService(service: "tests.\(UUID().uuidString)")

        let accounts = try keychain.accounts()

        #expect(accounts.isEmpty)
    }
}
