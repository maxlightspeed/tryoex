//
//  Double+Extensions.swift
//  Tryoex
//
//  Created by shreenidhi vm on 21/02/24.
//

import Foundation
extension Double {
    func roundedTo2DecimalPlaces() -> Double {
        return (self * 100).rounded() / 100
    }
}
