//
//  CurrencyFormatter.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

enum CurrencyFormatter {
    static func format(_ amount: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.locale = Locale(identifier: "sr_RS")
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2

        let number = NSDecimalNumber(decimal: amount)
        let formattedValue = formatter.string(from: number) ?? "\(amount)"

        return "\(formattedValue) RSD"
    }
}
