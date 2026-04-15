//
//  Account.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

struct Account: Identifiable, Equatable, Sendable {
    let id: String
    var balance: Decimal
}
