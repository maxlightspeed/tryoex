//
//  View+Extension.swift
//  Tryoex
//
//  Created by shreenidhi vm on 27/02/24.
//

import Foundation
import UIKit
import SwiftUI

extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
