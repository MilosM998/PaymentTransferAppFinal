//
//  TransferViewModel.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation
import Combine

@MainActor
final class TransferViewModel: ObservableObject {

    @Published var sourceAccountID: String = "ACC-001"
    @Published var destinationAccountID: String = "ACC-002"
    @Published var amountText: String = ""

    @Published private(set) var accounts: [Account] = []
    @Published private(set) var transactions: [Transaction] = []
    @Published private(set) var isLoading = false

    @Published var successMessage: String?
    @Published var errorMessage: String?

    private let paymentTransferService: PaymentTransferServiceProtocol
    private let accountRepository: AccountRepositoryProtocol
    private let transactionRepository: TransactionRepositoryProtocol

    init(
        paymentTransferService: PaymentTransferServiceProtocol,
        accountRepository: AccountRepositoryProtocol,
        transactionRepository: TransactionRepositoryProtocol
    ) {
        self.paymentTransferService = paymentTransferService
        self.accountRepository = accountRepository
        self.transactionRepository = transactionRepository
    }

    var isTransferButtonDisabled: Bool {
        let trimmedAmount = amountText.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !sourceAccountID.isEmpty,
              !destinationAccountID.isEmpty,
              sourceAccountID != destinationAccountID,
              let amount = Decimal(string: trimmedAmount.replacingOccurrences(of: ",", with: ".")),
              amount > 0,
              !isLoading else {
            return true
        }

        return false
    }

    func loadData() {
        Task {
            await refreshData()
        }
    }

    func performTransfer() {
        successMessage = nil
        errorMessage = nil
        Task {
            await submitTransfer()
        }
    }

    private func submitTransfer() async {
        successMessage = nil
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        let trimmedSource = sourceAccountID.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDestination = destinationAccountID.trimmingCharacters(in: .whitespacesAndNewlines)

        guard let amount = Decimal(string: amountText.replacingOccurrences(of: ",", with: ".")) else {
            errorMessage = "Unesite ispravan iznos."
            return
        }

        do {
            _ = try await paymentTransferService.transfer(
                from: trimmedSource,
                to: trimmedDestination,
                amount: amount
            )

            successMessage = "Transfer je uspešno izvršen."
            amountText = ""

            await refreshData()
        } catch let error as TransferError {
            errorMessage = error.localizedDescription
        } catch {
            errorMessage = "Došlo je do neočekivane greške."
        }
    }

    private func refreshData() async {
        accounts = await accountRepository.fetchAllAccounts()
        transactions = await transactionRepository.fetchAllTransactions()
    }
}
