//
//  DetailedTransactionView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 26/02/24.
//

import SwiftUI

struct DetailedTransactionView: View {
    @State var startDate: Date? = nil
    @State var endDate: Date? = nil
    @State var showDatePicker: Bool = false
    @State var searchText: String = ""
    var body: some View {
        VStack {
            
            
            HStack {
                Text("Transactions").foregroundStyle(.white).font(.title).bold()
                Spacer()
                Button {
                 showDatePicker = true
                }label:{
                    Image(systemName: "line.3.horizontal.decrease.circle")
                        .font(.title2)
                        .foregroundStyle(.white)
                }
            }.padding(.horizontal).padding(.top)
            
            HStack {
                ZStack{
                    TextField("Hello", text: $searchText, prompt: Text("Search entry by note").foregroundStyle(.gray)).font(.title3).padding().background(Color.customGray,in: .rect(cornerRadius: 10)).keyboardType(.default).foregroundStyle(.white).autocorrectionDisabled()
                    
                    HStack {
                        Spacer()
                        Button {
                         searchText = ""
                        }
                    label:{
                            Image(systemName: "xmark.circle.fill").font(.title3).foregroundStyle(.white)
                        }
                    }.padding()
                }
            }.padding(.horizontal)
            
            Spacer()
            ScrollView(.vertical) {
                TransactionCard(startDate: $startDate, endDate: $endDate, searchText: $searchText)
            }
            Spacer()
        }
        .sheet(isPresented: $showDatePicker, content: {
            DateIntervalPickerView(startDate: $startDate, endDate: $endDate, showDateIntervalView: $showDatePicker).presentationDetents([.fraction(0.40)]).presentationDragIndicator(.visible)
        })
    }
}

#Preview {
    DetailedTransactionView()
}
