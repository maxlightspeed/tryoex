//
//  SettingsManagerView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 01/03/24.
//

import SwiftUI

struct SettingsManagerView: View {
    @State var showCurrencyMenu: Bool = false
    @EnvironmentObject var currencyViewModel:CurrencyViewModel
    @State var showConfirmEraseAllDataSheet: Bool = false
    var body: some View {
        VStack {
            
            HStack {
                Text("Settings")
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top)
            
            VStack {
                
                HStack {
                    Text("GENERAL")
                        .foregroundStyle(.white)
                        .bold()
                        .font(.subheadline)
                    Spacer()
                }
                
                Button {
                    showCurrencyMenu = true
                }label:{
                    HStack {
                        Image(systemName: "coloncurrencysign.square.fill")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                            .frame(width: 50,height: 25, alignment: .leading)
                        Text("Currency")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                        Spacer()
                        Text(currencyViewModel.currency == nil ? CurrencyHelper.getLocalCurrencyCode() : currencyViewModel.currency ?? "")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                        Image(systemName: "chevron.right")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                    }
                    .padding()
                    .background(Color.customGray,in: .rect(cornerRadius: 10))
                }
                
                Button {
                    currencyViewModel.currency = nil
                    UserDefaults.standard.setValue(nil, forKey: "com.cama.app.Tryoex.Currency")
                }label:{
                    HStack {
                        Image(systemName: "location.circle.fill")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                            .frame(width: 50,height: 25, alignment: .leading)
                        Text("Use local currency")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                        Spacer()
                        Text(CurrencyHelper.getLocalCurrencyCode())
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                        Image(systemName: "chevron.right")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                    }
                    .padding()
                    .background(Color.customGray,in: .rect(cornerRadius: 10))
                }
                
                Button {
                 showConfirmEraseAllDataSheet = true
                }label:{
                    HStack {
                        Image(systemName: "xmark.bin.fill")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                            .frame(width: 50,height: 25,alignment: .leading)
                        Text("Erase data")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .bold()
                    }
                    .padding()
                    .background(Color.customGray,in: .rect(cornerRadius: 10))
                }
            }
            .padding(.top)
            .padding(.horizontal)
            
            
            
            Spacer()
            
        }
        .background(Color.customBlack.ignoresSafeArea())
        .sheet(isPresented: $showCurrencyMenu) {
            SelectCurrencyView()
        }
        .sheet(isPresented: $showConfirmEraseAllDataSheet, content: {
            EraseAlldataView().presentationDetents([.fraction(0.25)]).presentationDragIndicator(.visible)
        })
    }
}

#Preview {
    SettingsManagerView()
}
