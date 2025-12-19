//
//  CurrencyViewModel.swift
//  Tryoex
//
//  Created by shreenidhi vm on 29/02/24.
//

import Foundation

class CurrencyViewModel: ObservableObject {
    @Published var currency: String? = nil
    
    init() {
//        UserDefaults.standard.setValue(nil, forKey: "com.cama.app.Tryoex.Currency")
        self.currency = UserDefaults.standard.string(forKey: "com.cama.app.Tryoex.Currency")
    }
    
    
}
