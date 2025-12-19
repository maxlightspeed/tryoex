//
//  DeleteBudgetView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 29/02/24.
//

import SwiftUI

struct DeleteBudgetView: View {
    @AppStorage("com.cama.app.Tryoex.MonthlyBudget") private var monthlyBudget: Double = 0.0
    @Binding var monthlyBudgetBinding: Double
    @State var monthlyBudgetAmount: String = ""
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack {
            Spacer()
            HStack {
                TextField("budget", text: $monthlyBudgetAmount, prompt: Text("0.00").foregroundStyle(.gray)).font(.title3).padding().background(Color.customGray,in: .rect(cornerRadius: 10)).keyboardType(.numberPad).foregroundStyle(.white)
            }.padding(.horizontal)
            
            Button {
                monthlyBudgetBinding = Double(monthlyBudgetAmount) ?? 0
                monthlyBudget = monthlyBudgetBinding
                dismiss()
                
            }label: {
                HStack {
                    Spacer()
                    Text("Edit Budget")
                        .foregroundStyle(.black)
                        .bold()
                    Spacer()
                }
                .padding()
                .background(.white, in: .rect(cornerRadius: 10))
                .padding()
            }
            
            HStack {
                Spacer()
                Text("Delete budget ?")
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                Spacer()
            }
            
            Button {
                monthlyBudgetBinding = 0.0
                monthlyBudget = 0.0
                dismiss()
            }label: {
                HStack{
                    Spacer()
                    Text("Delete Budget").foregroundStyle(.white).bold()
                    Spacer()
                }.padding().background(Color.red,in: .rect(cornerRadius: 10))
                    .padding(.horizontal)
            }
            Spacer()
        }.background(Color.customBlack)
    }
}

//#Preview {
//    DeleteBudgetView()
//}
