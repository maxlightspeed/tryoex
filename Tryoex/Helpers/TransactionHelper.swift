//
//  TransactionHelper.swift
//  Tryoex
//
//  Created by shreenidhi vm on 28/02/24.
//

import Foundation
class TransactionHelper {
    
    static func expensesForThisMonth(transactions: [Transaction]) -> Double {
           let calendar = Calendar.current
           let now = Date()
           let thisMonthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: now))!
           let nextMonthStart = calendar.date(byAdding: .month, value: 1, to: thisMonthStart)!
           
           let thisMonthExpenses = transactions.filter { transaction in
               transaction.date >= thisMonthStart && transaction.date < nextMonthStart && transaction.transactionType == TransactionType.expense.rawValue
           }.reduce(0) { sum, transaction in
               sum + transaction.amount
           }
           
           return thisMonthExpenses
       }
    
    static func getTimeFromTransaction(transaction: Transaction) -> String {
        let formatter = DateFormatter()
        // Set the date format to use hour and minute with AM/PM
        formatter.dateFormat = "h:mm a" // "a" represents AM/PM
        
        let timeString = formatter.string(from: transaction.date)
        return timeString
    }
    
    
    static func calculateTotals(for period: Period, from transactions: [Transaction]) -> (income: Double, expenses: Double) {
            let startDate: Date
            switch period {
            case .today:
                startDate = Date.startOfToday()
            case .thisWeek:
                startDate = Date.startOfWeek()
            case .thisMonth:
                startDate = Date.startOfMonth()
            case .thisYear:
                startDate = Date.startOfThisYear()
            case .allTime:
                startDate = Date.distantPast
            }
            
            // Adjust the endDate to include the whole period specified
            let endDate: Date? = (period == .allTime) ? nil : Date().addingTimeInterval(24*60*60) // Adds a day to include today's transactions
            
            let filteredTransactions = transactions.filter { transaction in
                let isAfterStartDate = transaction.date >= startDate
                let isBeforeEndDate = endDate == nil ? true : transaction.date < endDate!
                return isAfterStartDate && isBeforeEndDate
            }
            
            let income = filteredTransactions
                .filter { $0.transactionType == TransactionType.income.rawValue }
                .reduce(0) { $0 + $1.amount }
            
            let expenses = filteredTransactions
                .filter { $0.transactionType == TransactionType.expense.rawValue }
                .reduce(0) { $0 + $1.amount }
            
            return (income, expenses)
        }
    
  
}
