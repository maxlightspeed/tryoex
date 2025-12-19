//
//  TodayCard.swift
//  Tryoex
//
//  Created by shreenidhi vm on 21/02/24.
//

import SwiftUI
import SwiftData

struct TransactionCard: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Transaction.date,order: .reverse) var transactions: [Transaction]
    
    @State var calendar = Calendar.current
    @State var today: Date = .now
    @State var yesterday: Date? = nil
    @Binding var startDate: Date?
    @Binding var endDate: Date?
    
    @Binding var searchText: String
    
   
    
    
    var body: some View {
        
        
        
     
        if !transactions.isEmpty{
                VStack{
                    
                    
                    
                    ForEach(Array(transactions.filter({ searchText.isEmpty ? true : $0.note.contains(searchText) }).enumerated()),id: \.element) { index,transaction in
                        
                        HStack{
                            Spacer()
                            if startDate == nil && endDate == nil{
                                VStack{
                                    if index == 0 || !calendar.isDate(transactions[index].date, inSameDayAs: transactions[index - 1].date){
                                        VStack{
                                            HStack {
                                                if calendar.isDate(transaction.date, inSameDayAs: today){
                                                    Text("TODAY").font(.callout).foregroundStyle(.white).bold()
                                                }else if calendar.isDate(transaction.date, inSameDayAs: yesterday ?? .now){
                                                    Text("YESTERDAY").font(.callout).foregroundStyle(.white).bold()
                                                } else {
                                                    Text(DateFormatter.formatToString(date: transaction.date)).font(.callout).foregroundStyle(.white).bold()
                                                    
                                                    
                                                }
                                                Spacer()
                                                
                                            }.padding(.horizontal).padding(.bottom,-5).padding(.top)
                                            
                                            RoundedRectangle(cornerRadius: 10).frame(height: 2).foregroundStyle(.white).padding(.horizontal)
                                        }
                                    }
                                    TransactionCardSubView(transaction: transaction)

                                }
                            }else if transaction.date >= startDate ?? .now  && transaction.date <= endDate ?? .now{
                                VStack{
                                    if index == 0 || !calendar.isDate(transactions[index].date, inSameDayAs: transactions[index - 1].date){
                                        VStack{
                                            HStack {
                                                if calendar.isDate(transaction.date, inSameDayAs: today){
                                                    Text("TODAY").font(.callout).foregroundStyle(.white).bold()
                                                }else if calendar.isDate(transaction.date, inSameDayAs: yesterday ?? .now){
                                                    Text("YESTERDAY").font(.callout).foregroundStyle(.white).bold()
                                                } else {
                                                    Text(DateFormatter.formatToString(date: transaction.date)).font(.callout).foregroundStyle(.white).bold()
                                                    
                                                    
                                                }
                                                Spacer()
                                                
                                            }.padding(.horizontal).padding(.bottom,-5).padding(.top)
                                            
                                            RoundedRectangle(cornerRadius: 10).frame(height: 2).foregroundStyle(.white).padding(.horizontal)
                                        }
                                    }
                                    TransactionCardSubView(transaction: transaction)

                                }
                            }
                                Spacer()
                            }
                            
                            
                            
                        }
                        
                        Spacer()
                        
                    }
                .onAppear {
                    yesterday = calendar.date(byAdding: .day, value: -1, to: today)

                }
        }else {
            VStack {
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
                    Text("No Transactions")
                        .font(.title)
                        .foregroundStyle(.white)
                        .bold()
                    Spacer()
                }
                
                HStack {
                    Spacer()
                        Text("Start adding expenses by clicking the plus button")
                        .foregroundStyle(.white)
                        .font(.subheadline)
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    Image(systemName: "arrow.down").foregroundStyle(.white)
                        .bold()
                        .font(.largeTitle)
                    Spacer()
                }.padding(.horizontal).padding(.top)
                
                Spacer()
                
            }
        }

      
            
            
            
            
        }
        
        func startOfToday() -> Date {
            return Calendar.current.startOfDay(for: Date())
        }
        
    }


//#Preview {
//    
//        
//        TransactionCard().modelContainer(for: Transaction.self, inMemory: true)
//    
//}
