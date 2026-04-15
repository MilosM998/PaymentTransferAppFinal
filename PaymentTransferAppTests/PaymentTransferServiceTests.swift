//
//  PaymentTransferServiceTests.swift
//  PaymentTransferAppTests
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import XCTest
@testable import PaymentTransferApp

@MainActor
final class PaymentTransferServiceTests: XCTestCase {

    private var accountRepository: InMemoryAccountRepository!
    private var transactionRepository: InMemoryTransactionRepository!
    private var service: PaymentTransferService!

    override func setUp() {
        super.setUp()

        accountRepository = InMemoryAccountRepository(accounts: [
            Account(id: "ACC-001", balance: 1000),
            Account(id: "ACC-002", balance: 500),
            Account(id: "ACC-003", balance: 250)
        ])

        transactionRepository = InMemoryTransactionRepository()

        service = PaymentTransferService(
            accountRepository: accountRepository,
            transactionRepository: transactionRepository
        )
    }

    override func tearDown() {
        accountRepository = nil
        transactionRepository = nil
        service = nil
        super.tearDown()
    }

    func testTransferSucceedsAndUpdatesBothAccounts() async throws {
        let transaction = try await service.transfer(
            from: "ACC-001",
            to: "ACC-002",
            amount: 100
        )

        let updatedSource = await accountRepository.fetchAccount(by: "ACC-001")
        let updatedDestination = await accountRepository.fetchAccount(by: "ACC-002")
        let transactions = await transactionRepository.fetchAllTransactions()

        XCTAssertEqual(transaction.sourceAccountID, "ACC-001")
        XCTAssertEqual(transaction.destinationAccountID, "ACC-002")
        XCTAssertEqual(transaction.amount, 100)

        XCTAssertEqual(updatedSource?.balance, 900)
        XCTAssertEqual(updatedDestination?.balance, 600)
        XCTAssertEqual(transactions.count, 1)
    }

    func testTransferFailsWhenAmountIsZero() async {
        do {
            _ = try await service.transfer(
                from: "ACC-001",
                to: "ACC-002",
                amount: 0
            )
            XCTFail("Očekivana je greška invalidAmount")
        } catch let error as TransferError {
            XCTAssertEqual(error, .invalidAmount)
        } catch {
            XCTFail("Neočekivana greška: \(error)")
        }
    }

    func testTransferFailsWhenSourceAndDestinationAreSame() async {
        do {
            _ = try await service.transfer(
                from: "ACC-001",
                to: "ACC-001",
                amount: 100
            )
            XCTFail("Očekivana je greška sameAccountTransfer")
        } catch let error as TransferError {
            XCTAssertEqual(error, .sameAccountTransfer)
        } catch {
            XCTFail("Neočekivana greška: \(error)")
        }
    }

    func testTransferFailsWhenSourceAccountDoesNotExist() async {
        do {
            _ = try await service.transfer(
                from: "ACC-999",
                to: "ACC-002",
                amount: 100
            )
            XCTFail("Očekivana je greška accountNotFound")
        } catch let error as TransferError {
            XCTAssertEqual(error, .accountNotFound("ACC-999"))
        } catch {
            XCTFail("Neočekivana greška: \(error)")
        }
    }

    func testTransferFailsWhenDestinationAccountDoesNotExist() async {
        do {
            _ = try await service.transfer(
                from: "ACC-001",
                to: "ACC-999",
                amount: 100
            )
            XCTFail("Očekivana je greška accountNotFound")
        } catch let error as TransferError {
            XCTAssertEqual(error, .accountNotFound("ACC-999"))
        } catch {
            XCTFail("Neočekivana greška: \(error)")
        }
    }

    func testTransferFailsWhenInsufficientFunds() async {
        do {
            _ = try await service.transfer(
                from: "ACC-003",
                to: "ACC-001",
                amount: 500
            )
            XCTFail("Očekivana je greška insufficientFunds")
        } catch let error as TransferError {
            XCTAssertEqual(error, .insufficientFunds)
        } catch {
            XCTFail("Neočekivana greška: \(error)")
        }
    }

    func testSuccessfulTransferIsRecorded() async throws {
        _ = try await service.transfer(
            from: "ACC-001",
            to: "ACC-002",
            amount: 250
        )

        let transactions = await transactionRepository.fetchAllTransactions()

        XCTAssertEqual(transactions.count, 1)
        XCTAssertEqual(transactions.first?.sourceAccountID, "ACC-001")
        XCTAssertEqual(transactions.first?.destinationAccountID, "ACC-002")
        XCTAssertEqual(transactions.first?.amount, 250)
    }
}
