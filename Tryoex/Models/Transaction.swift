//
//  Item.swift
//  DimeDash
//
//  Created by shreenidhi vm on 07/02/24.
//

import Foundation
import SwiftData

@Model
final class Transaction {
    var note            : String
    var amount          : Double
    var transactionType : String
    var date            : Date
    var category        : String
    init(note: String, amount: Double, type: TransactionType, date: Date,category: String) {
        self.note = note
        self.amount = amount
        self.transactionType = type.rawValue
        self.date = date
        self.category = category
    }
    
}
