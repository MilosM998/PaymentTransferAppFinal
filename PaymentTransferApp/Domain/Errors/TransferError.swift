//
//  TransferError.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

enum TransferError: LocalizedError, Equatable, Sendable {
    case invalidAmount
    case sameAccountTransfer
    case accountNotFound(String)
    case insufficientFunds

    var errorDescription: String? {
        switch self {
        case .invalidAmount:
            return "Iznos transfera mora biti veći od nule."
        case .sameAccountTransfer:
            return "Pošiljalac i primalac ne mogu biti isti račun."
        case .accountNotFound(let accountID):
            return "Račun sa ID-jem \(accountID) nije pronađen."
        case .insufficientFunds:
            return "Na računu nema dovoljno sredstava."
        }
    }
}
