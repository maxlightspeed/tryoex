//
//  DateIntervalPickerview.swift
//  Tryoex
//
//  Created by shreenidhi vm on 26/02/24.
//

import SwiftUI

struct DateIntervalPickerView: View {
    @Binding var startDate: Date?
    @Binding var endDate: Date?
    @State var startDateTemp: Date = .now
    @State var endDateTemp: Date = .now
    @Binding var showDateIntervalView: Bool
    var body: some View {
        VStack {
            Spacer()
            HStack {
                DatePicker(selection: $startDateTemp ,displayedComponents: .date) {
                    Text("Start date").font(.title2).bold()
                }.tint(.white).colorInvert()
                
            }.padding(.horizontal)
            
            HStack {
                DatePicker(selection: $endDateTemp ,displayedComponents: .date) {
                    Text("End date").font(.title2).bold()
                }.tint(.white).colorInvert()
                
            }.padding(.horizontal)
            
            Button {
                if startDateTemp != .now && endDateTemp != .now {
                    startDate = startDateTemp
                    endDate = endDateTemp
                }
                showDateIntervalView = false
            }label: {
                HStack{
                    Spacer()
                    Text("Apply filter").foregroundStyle(.white).bold()
                    Spacer()
                }.padding().background(Color.green,in: .rect(cornerRadius: 10))
                    .padding(.horizontal)
            }
            
            Button {
                startDate = nil
                endDate = nil
                startDateTemp = .now
                endDateTemp = .now
            }label: {
                HStack{
                    Spacer()
                    Text("Remove filters").foregroundStyle(.white).bold()
                    Spacer()
                }.padding().background(Color.red,in: .rect(cornerRadius: 10))
                    .padding(.horizontal)
            }
            
            Spacer()
        }.background(Color.customBlack)
    }
}

#Preview {
    DetailedTransactionView()
}
