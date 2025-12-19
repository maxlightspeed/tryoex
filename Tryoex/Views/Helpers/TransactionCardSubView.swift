//
//  TransactionCardSubView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 23/02/24.
//

import SwiftUI

struct TransactionCardSubView: View {
    @EnvironmentObject var currencyViewModel:CurrencyViewModel
    @Environment(\.modelContext) private var context
    @State var offset: CGFloat = .zero
    @State var trashCanIsRed: Bool = false
    var transaction: Transaction
    @State var showConfirmDeleteView: Bool = false
    @State var showEditTransactionView: Bool = false
    var body: some View {
        ZStack{
            HStack{
                Spacer()
                Image(systemName: "trash.fill").font(.subheadline).foregroundStyle( trashCanIsRed ? .red : .black).padding(10).background(Color.white,in: .circle).bold().padding(.trailing)
                
            }
            HStack{
                Text((transaction.transactionType == "Income" ? incomeCategoriesDictionary[transaction.category] : expeseCategoriesDictionary[transaction.category]) ?? "" ).frame(width: 38, height: 41, alignment: .center).font(.title3).padding(10).background(Color.customGray,in: .rect(cornerRadius: 10))
                
                VStack(alignment: .leading,spacing: 7){
                    Text(transaction.category).font(.title2).foregroundStyle(.white).bold()
                    Text("\(TransactionHelper.getTimeFromTransaction(transaction: transaction))").foregroundStyle(.white)
                }
                Spacer()
                Text(transaction.transactionType == "Income" ? "+\(CurrencyHelper.formatCurrency(amount: transaction.amount, countryCode: currencyViewModel.currency) ?? "")" : "-\(CurrencyHelper.formatCurrency(amount: transaction.amount, countryCode: currencyViewModel.currency) ?? "")" ).minimumScaleFactor(0.001)
                    .foregroundStyle(transaction.transactionType == "Income" ? .green : .white).font(.title2).bold()
            }.padding(.horizontal).padding(.vertical,5).background(Color.customBlack)
                .offset(x: offset)
                .gesture(
                DragGesture()
                    
                    .onChanged({ value in
                        withAnimation(.spring()) {
                            offset = value.translation.width
                            if offset < -100 {
                                trashCanIsRed = true
                            }else {
                                trashCanIsRed = false
                            }
                        }
                    })
                    .onEnded({ value in
                        if offset < -100 {
                            withAnimation(.smooth){
//                                context.delete(transaction)
                                showConfirmDeleteView = true
                                
                            }
                            withAnimation(.smooth){
                                offset = .zero
                            }
                        }else {
                            withAnimation(.smooth){
                                offset = .zero
                            }
                        }
                    })
                )
        }
        .onTapGesture {
            showEditTransactionView.toggle()
        }
        .sheet(isPresented: $showConfirmDeleteView, content: {
            ConfirmDeleteView(showConfirmDeleteView: $showConfirmDeleteView, transaction: transaction).presentationDetents([.fraction(0.35)]).presentationDragIndicator(.visible)
        })
        .sheet(isPresented: $showEditTransactionView, content: {
            AddTransactionView(transactionToEdit: transaction)
        })
    }
}

//#Preview {
//    TransactionCard().modelContainer(for: Transaction.self, inMemory: true)
//}
