import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Account.createdAt, order: .forward) private var accounts: [Account]

    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                if accounts.isEmpty {
                    ContentUnavailableView("Keine Konten", systemImage: "creditcard",
                                           description: Text("Tippe auf + um ein Konto anzulegen."))
                } else {
                    ForEach(accounts) { account in
                        HStack {
                            Text(account.name)
                            Spacer()
                            Text(Double(truncating: account.openingBalance as NSDecimalNumber), format: .currency(code: "CHF"))
                                .foregroundStyle(.secondary)
                        }
                    }
                    .onDelete(perform: deleteAccounts)
                }
            }
            .navigationTitle("Konten")
            .toolbar {
            #if os(iOS)
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            #else
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            #endif
            }

            .sheet(isPresented: $showingAdd) {
                AddAccountView()
            }
        }
    }

    private func deleteAccounts(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(accounts[index])
        }
        try? modelContext.save()
    }
}

struct AddAccountView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var name: String = ""
    @State private var balanceText: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Konto") {
                    TextField("Name", text: $name)
                    TextField("Startsaldo (z.B. 1250.50)", text: $balanceText)
#if os(iOS)
    .keyboardType(.decimalPad)
#endif
                }
            }
            .navigationTitle("Neues Konto")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") { save() }
                        .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }

    private func save() {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)

        // Einfaches Parsing: Komma oder Punkt akzeptieren
        let normalized = balanceText.replacingOccurrences(of: ",", with: ".")
        let decimal = Decimal(string: normalized) ?? 0

        let account = Account(name: trimmed, openingBalance: decimal)
        modelContext.insert(account)
        try? modelContext.save()
        dismiss()
    }
}
