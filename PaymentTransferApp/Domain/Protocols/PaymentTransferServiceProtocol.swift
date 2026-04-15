//
//  PaymentTransferServiceProtocol.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

protocol PaymentTransferServiceProtocol: Sendable {
    @discardableResult
    func transfer(
        from sourceAccountID: String,
        to destinationAccountID: String,
        amount: Decimal
    ) async throws -> Transaction
}
