//
//  ContentView.swift
//  PaymentTransferApp
//
//  Created by Milos Miljic on 15. 4. 2026..
//

import SwiftUI

struct TransferView: View {

    @StateObject private var viewModel: TransferViewModel

    init(viewModel: TransferViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    transferSection
                    accountsSection
                    transactionsSection
                }
                .padding()
            }
            .navigationTitle("Prenos sredstava")
            .onAppear {
                viewModel.loadData()
            }
        }
    }

    private var transferSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Novi transfer")
                .font(.headline)

            VStack(alignment: .leading, spacing: 6) {
                Text("Račun pošiljaoca")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Picker("Račun pošiljaoca", selection: $viewModel.sourceAccountID) {
                    ForEach(viewModel.accounts) { account in
                        Text(account.id).tag(account.id)
                    }
                }
                .pickerStyle(.menu)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Račun primaoca")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Picker("Račun primaoca", selection: $viewModel.destinationAccountID) {
                    ForEach(viewModel.accounts) { account in
                        Text(account.id).tag(account.id)
                    }
                }
                .pickerStyle(.menu)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Iznos")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                TextField("Unesite iznos", text: $viewModel.amountText)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.decimalPad)
                    .onChange(of: viewModel.amountText) { _, newValue in
                        let filtered = newValue.filter { "0123456789,.".contains($0) }
                        if filtered != newValue {
                            viewModel.amountText = filtered
                        }
                    }
            }

            Button {
                viewModel.performTransfer()
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                } else {
                    Text("Izvrši transfer")
                        .frame(maxWidth: .infinity)
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isTransferButtonDisabled)

            if let successMessage = viewModel.successMessage {
                Text(successMessage)
                    .foregroundStyle(.green)
                    .font(.subheadline)
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.subheadline)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var accountsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Računi")
                .font(.headline)

            ForEach(viewModel.accounts) { account in
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(account.id)
                            .font(.headline)
                        Text("Dostupno stanje")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text(CurrencyFormatter.format(account.balance))
                        .font(.headline)
                        .fontWeight(.semibold)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }

    private var transactionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Transakcije")
                .font(.headline)

            if viewModel.transactions.isEmpty {
                VStack(alignment: .center, spacing: 8) {
                    Image(systemName: "tray")
                        .font(.system(size: 28))
                        .foregroundStyle(.secondary)

                    Text("Još nema evidentiranih transakcija.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            } else {
                ForEach(viewModel.transactions) { transaction in
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Sa računa \(transaction.sourceAccountID) na račun \(transaction.destinationAccountID)")
                            .font(.headline)

                        Text("Iznos: \(CurrencyFormatter.format(transaction.amount))")
                            .font(.subheadline)

                        Text("Datum: \(transaction.timestamp.formatted(date: .abbreviated, time: .shortened))")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }
}
