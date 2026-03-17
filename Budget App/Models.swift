import Foundation
import SwiftData

@Model
final class Account {
    var name: String
    var openingBalance: Decimal
    var createdAt: Date

    init(name: String, openingBalance: Decimal, createdAt: Date = .now) {
        self.name = name
        self.openingBalance = openingBalance
        self.createdAt = createdAt
    }
}
