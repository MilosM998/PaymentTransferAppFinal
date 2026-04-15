//
//  AccountRepositoryProtocol.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import Foundation

protocol AccountRepositoryProtocol: Sendable {
    func fetchAccount(by id: String) async -> Account?
    func fetchAllAccounts() async -> [Account]
    func save(_ account: Account) async
}
