//
//  TryoexApp.swift
//  Tryoex
//
//  Created by shreenidhi vm on 21/02/24.
//

import SwiftUI
import SwiftData

@main
struct TryoexApp: App {
    @Environment(\.modelContext) private var context
    var body: some Scene {
        WindowGroup {
            ContentView()
              
        }
        .modelContainer(for: [Transaction.self])
    }
}
