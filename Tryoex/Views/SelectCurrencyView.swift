//
//  SelectCurrencyView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 01/03/24.
//

import SwiftUI

struct SelectCurrencyView: View {
    @EnvironmentObject var currencyViewModel:CurrencyViewModel
    @Environment(\.dismiss) private var dismiss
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
                
                Text("Currencies")
                    .foregroundStyle(.white)
                    .font(.title)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top)
            
            ScrollView(.vertical) {
                ForEach(currencyCodesDict.keys.sorted(), id: \.self) { key in
                    Button {
                        currencyViewModel.currency = currencyCodesDict[key]
                        UserDefaults.standard.setValue(currencyCodesDict[key], forKey: "com.cama.app.Tryoex.Currency")
                        dismiss()
                    }label:{
                        VStack{
                            HStack{
                                Text("\(currencyCodesDict[key] ?? "")")
                                    .frame(width: 50,height: 25,alignment: .leading)
                                    .foregroundStyle(.white)
                                    .bold()
                                Text(key)
                                    .foregroundStyle(.white)
                                    .bold()
                                    .font(.callout)
                                Spacer()
                                if currencyViewModel.currency == nil{
                                    if CurrencyHelper.getLocalCurrencyCode() == currencyCodesDict[key]{
                                        Image(systemName: "checkmark")
                                            .foregroundStyle(.white)
                                            .bold()
                                            .font(.title3)
                                    }
                                }else{
                                    if currencyViewModel.currency == currencyCodesDict[key]{
                                        Image(systemName: "checkmark")
                                            .foregroundStyle(.white)
                                            .bold()
                                            .font(.title3)
                                    }
                                }
                            }
                            HStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .frame(height: 1)
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                }
                .padding()
                
            }
            .background(Color.customGray,in: .rect(cornerRadius: 10))
            .padding()
        }.background(Color.customBlack.ignoresSafeArea())
    }
}

#Preview {
    SelectCurrencyView()
}
