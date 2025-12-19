//
//  AddMonthlyBudgetViews.swift
//  Tryoex
//
//  Created by shreenidhi vm on 28/02/24.
//

import SwiftUI

struct AddMonthlyBudgetView: View {
    @AppStorage("com.cama.app.Tryoex.MonthlyBudget") private var monthlyBudget: Double = 0.0
    @State var monthlyBudgetAmount: String = ""
    @Environment(\.dismiss) private var dismiss
    @Binding var monthlyBudgetBinding: Double
    var body: some View {
        VStack {
            HStack {
                Button {
                 dismiss()
                    
                }label:{
                    Image(systemName: "chevron.left")
                        .padding()
                        .foregroundStyle(.black)
                        .bold()
                        .background(Color.white, in: .circle)
                        .padding(.trailing)
                }
                Text("Add budget")
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                Spacer()
                Button {
                    hideKeyboard()
                }label: {
                    Image(systemName: "keyboard.chevron.compact.down").font(.title3).foregroundStyle(.white).padding(10).bold()
                }
            }.padding(.horizontal).padding(.top)
            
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
                    Text("Add Budget")
                        .foregroundStyle(.black)
                        .bold()
                    Spacer()
                }
                .padding()
                .background(.white, in: .rect(cornerRadius: 10))
                .padding()
            }
            
            
            
            Spacer()
            
        }.background(Color.customBlack)
    }
}

//#Preview {
//    AddMonthlyBudgetView()
//}
