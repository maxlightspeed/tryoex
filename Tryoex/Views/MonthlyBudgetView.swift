//
//  MonthlyBudgetView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 28/02/24.
//

import SwiftUI
import SwiftData

struct MonthlyBudgetView: View {
    @EnvironmentObject var currencyViewModel:CurrencyViewModel
    @AppStorage("com.cama.app.Tryoex.MonthlyBudget") private var monthlyBudget: Double = 0.0
    @State var monthlyBudgetAmount: Double = 0.0
    @State var showAddMonthlyBudgetVieww: Bool = false
    @Query(sort: \Transaction.date) var transactions: [Transaction]
    var expensesInThisMonth: Double {
        TransactionHelper.expensesForThisMonth(transactions: transactions)
    }
    @State var showDeleteView: Bool = false
    
    var body: some View {
        
            VStack {
                if monthlyBudgetAmount != 0.0{
                    VStack{
                        HStack {
                            Text("Monthly Budget")
                                .foregroundStyle(.white)
                                .font(.title)
                                .bold()
                            Spacer()
                            Button {
                                showAddMonthlyBudgetVieww = true
                            }label:{
                                Image(systemName: "plus.circle.fill")
                                    .font(.title)
                                    .foregroundStyle(.white)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        Spacer()
                        
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Expenses")
                                    .font(.subheadline)
                                    .foregroundStyle(.white)
                                    .bold()
                                Text(CurrencyHelper.formatCurrency(amount: expensesInThisMonth,countryCode: currencyViewModel.currency) ?? "")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .bold()
                            }
                            Spacer()
                        }
                        .padding()
                        .background(Color.customGray,in: .rect(cornerRadius: 10))
                        .padding(.horizontal)
                        
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Budget")
                                    .font(.subheadline)
                                    .foregroundStyle(.white)
                                    .bold()
                                Text(CurrencyHelper.formatCurrency(amount: monthlyBudgetAmount,countryCode: currencyViewModel.currency) ?? "")
                                    .font(.title2)
                                    .foregroundStyle(.white)
                                    .bold()
                            }
                            Spacer()
                        }
                        .padding()
                        .background(Color.customGray,in: .rect(cornerRadius: 10))
                        .padding(.horizontal)
                        
                        ZStack {
                            Circle()
                                .stroke(Color.green,style: StrokeStyle(lineWidth: 20))
                            Circle()
                                .trim(from: 0.0,to: expensesInThisMonth / monthlyBudget)
                                .stroke(Color.red,style: StrokeStyle(lineWidth: 20))
                                .rotationEffect(.degrees(-90.0))
                            
                            Text("\(String(( (expensesInThisMonth / monthlyBudget) * 100).roundedTo2DecimalPlaces() )) %")
                                .font(.title)
                                .foregroundStyle(.white)
                                .bold()
                                
                                
                            
                            
                            
                        }.padding(30)
                            .onTapGesture {
                                showDeleteView = true
                            }
                        Spacer()
                    }
                }else {
                    VStack {
                        HStack {
                            Text("Monthly Budget")
                                .foregroundStyle(.white)
                                .font(.title)
                                .bold()
                            Spacer()
                            Button {
                                showAddMonthlyBudgetVieww = true
                            }label:{
                                Image(systemName: "plus.circle.fill")
                                    .font(.title)
                                    .foregroundStyle(.white)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        Spacer()
                        
                        HStack {
                            Spacer()
                            Image(systemName: "list.bullet.rectangle.portrait").foregroundStyle(.white)
                                .bold()
                                .font(.largeTitle)
                            Spacer()
                        }.padding(.horizontal)
                        
                        HStack {
                            Spacer()
                            Text("Budget Absent")
                                .font(.title)
                                .foregroundStyle(.white)
                                .bold()
                            Spacer()
                        }
                        
                        HStack {
                            Spacer()
                                Text("Add monthly budget by clicking the plus button")
                                .foregroundStyle(.white)
                                .font(.subheadline)
                            Spacer()
                        }
                        
                        HStack {
                            Spacer()
                            Image(systemName: "arrow.up.forward").foregroundStyle(.white)
                                .bold()
                                .font(.largeTitle)
                            Spacer()
                        }.padding(.horizontal).padding(.top)
                        
                        Spacer()
                        
                    }
                }
            }
            .sheet(isPresented: $showAddMonthlyBudgetVieww, content: {
                AddMonthlyBudgetView(monthlyBudgetBinding: $monthlyBudgetAmount)
            })
            .onAppear {
                monthlyBudgetAmount = monthlyBudget
            }
            .sheet(isPresented: $showDeleteView) {
                DeleteBudgetView(monthlyBudgetBinding: $monthlyBudgetAmount).presentationDetents([.fraction(0.5)]).presentationDragIndicator(.visible)
            }
        
    }
}

#Preview {
    MonthlyBudgetView()
}
