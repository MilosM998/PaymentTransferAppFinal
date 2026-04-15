//
//  InMemoryTransactionRepository.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

actor InMemoryTransactionRepository: TransactionRepositoryProtocol {

    private var storage: [Transaction] = []

    func save(_ transaction: Transaction) async {
        storage.append(transaction)
    }

    func fetchAllTransactions() async -> [Transaction] {
        storage.sorted { $0.timestamp > $1.timestamp }
    }
}
