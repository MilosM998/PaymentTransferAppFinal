//
//  InMemoryAccountRepository.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

actor InMemoryAccountRepository: AccountRepositoryProtocol {

    private var storage: [String: Account]

    init(accounts: [Account]) {
        self.storage = Dictionary(uniqueKeysWithValues: accounts.map { ($0.id, $0) })
    }

    func fetchAccount(by id: String) async -> Account? {
        storage[id]
    }

    func fetchAllAccounts() async -> [Account] {
        storage.values.sorted { $0.id < $1.id }
    }

    func save(_ account: Account) async {
        storage[account.id] = account
    }
}
