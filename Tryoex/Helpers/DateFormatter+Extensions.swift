//
//  DateFormatter.swift
//  Tryoex
//
//  Created by shreenidhi vm on 22/02/24.
//

import Foundation
extension DateFormatter {
    static func formatToString(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy" // Day, month abbreviation, full year
        formatter.locale = Locale(identifier: "en_US") // Ensure English month names
        return formatter.string(from: date)
    }
}
