//
//  ConfirmDeleteView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 24/02/24.
//

import SwiftUI

struct ConfirmDeleteView: View {
    @Environment(\.modelContext) private var context
    @Binding var showConfirmDeleteView: Bool
    var transaction: Transaction
    var body: some View {
        VStack {
            Spacer()
            HStack{
                Text("Delete '\(transaction.note)'?").foregroundStyle(.white).bold()
                Spacer()
            }.padding(.horizontal)
            HStack{
                Text("This action cannot be undone.").foregroundStyle(.gray).bold()
                Spacer()
            }.padding(.horizontal)
            Button {
                context.delete(transaction)
            }label: {
                HStack{
                    Spacer()
                    Text("Delete").foregroundStyle(.white).bold()
                    Spacer()
                }.padding().background(Color.red,in: .rect(cornerRadius: 10))
                    .padding(.horizontal)
            }
            
            Button {
                showConfirmDeleteView = false
            }label: {
                HStack{
                    Spacer()
                    Text("Cancel").foregroundStyle(.white).bold()
                    Spacer()
                }.padding().background(Color.gray,in: .rect(cornerRadius: 10))
                    .padding(.horizontal)
            }
            Spacer()
        }.background(Color.customBlack)
    }
}

//#Preview {
//    TransactionCard()
//}
