//
//  CurrencyFormatHelper.swift
//  Tryoex
//
//  Created by shreenidhi vm on 27/02/24.
//

import Foundation

class CurrencyHelper {
    
    static func formatCurrency(amount: Double, countryCode: String? = nil) -> String? {
        if countryCode == nil {
            let formatter = NumberFormatter()
                    formatter.numberStyle = .currency
                    formatter.locale = Locale.current
                    
                    // Convert Double to NSNumber
                    let amountNumber = NSNumber(value: amount)
                    
                    return formatter.string(from: amountNumber)
        } else {
            let formatter = NumberFormatter()
            formatter.numberStyle = .currency
            formatter.currencyCode = countryCode
            
            // Convert Double to NSNumber
            let amountNumber = NSNumber(value: amount)
            
            return formatter.string(from: amountNumber)
        }
    }
    
    static func getLocalCurrencyCode() -> String {
            // Get the current locale of the device
            let locale = Locale.current
            
            // Fetch the currency code associated with the current locale
        if let currencyCode = locale.currency?.identifier {
                return currencyCode // Returns the three-letter currency code, e.g., "INR", "USD"
            } else {
                return "Currency code not found"
            }
        }
}

