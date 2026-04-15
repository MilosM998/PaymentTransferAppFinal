//
//  PaymentTransferAppApp.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import SwiftUI

@main
struct PaymentTransferAppApp: App {

    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            TransferView(
                viewModel: TransferViewModel(
                    paymentTransferService: container.paymentTransferService,
                    accountRepository: container.accountRepository,
                    transactionRepository: container.transactionRepository
                )
            )
        }
    }
}
