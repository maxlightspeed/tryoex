//
//  Date+Extensions.swift
//  Tryoex
//
//  Created by shreenidhi vm on 28/02/24.
//

import Foundation
extension Date {
    static func startOfToday() -> Date {
        return Calendar.current.startOfDay(for: Date())
    }
    
    static func startOfWeek() -> Date {
        let calendar = Calendar.current
        let currentDate = Date()
        let weekDay = calendar.component(.weekday, from: currentDate)
        let daysToSubtract = weekDay - calendar.firstWeekday
        let startOfWeekDate = calendar.date(byAdding: .day, value: -daysToSubtract, to: currentDate)!
        return calendar.startOfDay(for: startOfWeekDate)
    }
    
    static func startOfMonth() -> Date {
        let calendar = Calendar.current
        let currentDate = Date()
        let components = calendar.dateComponents([.year, .month], from: currentDate)
        return calendar.date(from: components)!
    }
    static func startOfThisYear() -> Date {
           let calendar = Calendar.current
           let components = calendar.dateComponents([.year], from: Date())
           return calendar.date(from: components)!
       }
}
