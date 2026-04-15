//
//  TransactionRepositoryProtocol.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

protocol TransactionRepositoryProtocol {
    func save(_ transaction: Transaction) async
    func fetchAllTransactions() async -> [Transaction]
}
