//
//  AppContainer.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

final class AppContainer {

    let accountRepository: AccountRepositoryProtocol
    let transactionRepository: TransactionRepositoryProtocol
    let paymentTransferService: PaymentTransferServiceProtocol

    init() {
        let accountRepository = InMemoryAccountRepository(accounts: [
            Account(id: "ACC-001", balance: 1000),
            Account(id: "ACC-002", balance: 500),
            Account(id: "ACC-003", balance: 250)
        ])

        let transactionRepository = InMemoryTransactionRepository()

        let paymentTransferService = PaymentTransferService(
            accountRepository: accountRepository,
            transactionRepository: transactionRepository
        )

        self.accountRepository = accountRepository
        self.transactionRepository = transactionRepository
        self.paymentTransferService = paymentTransferService
    }
}
