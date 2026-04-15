//
//  Transaction.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

struct Transaction: Identifiable, Equatable, Sendable {
    let id: UUID
    let sourceAccountID: String
    let destinationAccountID: String
    let amount: Decimal
    let timestamp: Date
}
