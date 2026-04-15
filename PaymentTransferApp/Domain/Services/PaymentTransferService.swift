//
//  PaymentTransferService.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

final class PaymentTransferService: PaymentTransferServiceProtocol {

    private let accountRepository: AccountRepositoryProtocol
    private let transactionRepository: TransactionRepositoryProtocol

    init(
        accountRepository: AccountRepositoryProtocol,
        transactionRepository: TransactionRepositoryProtocol
    ) {
        self.accountRepository = accountRepository
        self.transactionRepository = transactionRepository
    }

    @discardableResult
    func transfer(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) async throws -> Transaction {

        guard amount > 0 else {
            throw TransferError.invalidAmount
        }

        guard sourceAccountID != destinationAccountID else {
            throw TransferError.sameAccountTransfer
        }

        guard var sourceAccount = await accountRepository.fetchAccount(by: sourceAccountID) else {
            throw TransferError.accountNotFound(sourceAccountID)
        }

        guard var destinationAccount = await accountRepository.fetchAccount(by: destinationAccountID) else {
            throw TransferError.accountNotFound(destinationAccountID)
        }

        guard sourceAccount.balance >= amount else {
            throw TransferError.insufficientFunds
        }

        sourceAccount.balance -= amount
        destinationAccount.balance += amount

        await accountRepository.save(sourceAccount)
        await accountRepository.save(destinationAccount)

        let transaction = Transaction(
            id: UUID(),
            sourceAccountID: sourceAccountID,
            destinationAccountID: destinationAccountID,
            amount: amount,
            timestamp: Date()
        )

        await transactionRepository.save(transaction)

        return transaction
    }
}
