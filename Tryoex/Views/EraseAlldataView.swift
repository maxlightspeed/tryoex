//
//  EraseAlldataView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 03/03/24.
//

import SwiftUI

struct EraseAlldataView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack {
            Spacer()
            HStack{
                Text("Are you sure you want to erase all data ?").foregroundStyle(.white).bold()
                Spacer()
            }.padding(.horizontal)
            HStack{
                Text("This action cannot be undone.").foregroundStyle(.gray).bold()
                Spacer()
            }.padding(.horizontal)
            Button {
                do {
                    try context.delete(model: Transaction.self)
                } catch {
                    print("Failed to delete all schools.")
                }
                dismiss()
            }label: {
                HStack{
                    Spacer()
                    Text("Delete").foregroundStyle(.white).bold()
                    Spacer()
                }.padding().background(Color.red,in: .rect(cornerRadius: 10))
                    .padding(.horizontal)
            }
            Spacer()
        }.background(Color.customBlack)
    }
}

#Preview {
    EraseAlldataView()
}
