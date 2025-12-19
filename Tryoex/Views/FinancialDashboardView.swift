//
//  FinancialDashboardView.swift
//  DimeDash
//
//  Created by shreenidhi vm on 12/02/24.
//

import SwiftUI
import SwiftData

struct FinancialDashboardView: View {
    @EnvironmentObject var currencyViewModel:CurrencyViewModel
    @Environment(\.modelContext) private var context
    @Query(sort: \Transaction.date) var transactions: [Transaction]
    @Namespace private var animation
    @State var segment: Segments = .All
    @State var startDate: Date? = nil
    @State var endDate: Date? = nil
    @State var searchText: String = ""
    var expenseAmount: Double {
        TransactionHelper.calculateTotals(for: period, from: transactions).expenses
    }
    var incomeAmount: Double {
        TransactionHelper.calculateTotals(for: period, from: transactions).income
    }
    @State var intervalDate: String = "All Time"
    @State var period: Period = .allTime
    var body: some View {
        
        
        
        
        
        VStack(spacing: 0){
            header()
            
            
            totalBalance()
            
            incomeAndExpenseCards()
            
            
            
            ScrollView(.vertical) {
                TransactionCard(startDate: $startDate, endDate: $endDate, searchText: $searchText)
            }
            
            Spacer()
            
            
            
            
            
        }.background(Color.customBlack)
            .onChange(of: intervalDate) { oldValue, newValue in
                switch intervalDate {
                case "All time":
                    startDate = nil
                    endDate = nil
                    period = .allTime
                case "This week":
                    startDate = getCurrentWeekDates().0
                    endDate = getCurrentWeekDates().1
                    let dateFormatter = DateFormatter()
                    dateFormatter.dateStyle = .medium
                    dateFormatter.timeStyle = .none

                    let startOfYearFormatted = dateFormatter.string(from: startDate ?? .now )
                    let endOfYearFormatted = dateFormatter.string(from: endDate ?? .now )
                    
                    period = .thisWeek
                    
                case "This month":
                    startDate = getCurrentMonthDates().0
                    endDate = getCurrentMonthDates().1
                    period = .thisMonth
                case "This year":
                    startDate = getCurrentYearDates().0
                    endDate = getCurrentYearDates().1
                    period = .thisYear
                default:
                    startDate = nil
                    endDate = nil
                }
            }
    }

    @ViewBuilder
    func header() -> some View {
        HStack {
            
            Spacer()
            HStack {
                Menu("\(intervalDate)") {
                    Button("All time") {
                        intervalDate = "All time"
                    }
                    Button("This year") {
                        intervalDate = "This year"
                    }
                    Button("This month") {
                        intervalDate = "This month"
                    }
                    Button("This week") {
                        intervalDate = "This week"
                    }
                }.tint(.white)
                
            }.padding().background(Color.customGray, in: .rect(cornerRadius: 10))
            Spacer()
            
        }.padding().background(Color.customBlack.ignoresSafeArea(edges:.top))
    }
    
    
    @ViewBuilder
    func totalBalance() -> some View {
        let totalBalance = calculateTotalBalance(from: transactions)
        HStack {
            VStack(alignment: .leading){
                Text(CurrencyHelper.formatCurrency(amount: totalBalance,countryCode: currencyViewModel.currency) ?? "").foregroundStyle(.white).font(.largeTitle).bold()
                Text("Total Balance").foregroundStyle(.white).font(.title3).bold()
            }
            Spacer()
            
        }.padding().background(Color.customGray, in: .rect(cornerRadius: 10)).padding(.horizontal).padding(.bottom)
        
        
    }
    
    @ViewBuilder
    func incomeAndExpenseCards() -> some View {
        VStack {
            ForEach(TransactionType.allCases,id:\.rawValue){ category in
                HStack {
                    Image(systemName: category == .income ? "arrow.up.right" : "arrow.down.right")
                        .foregroundStyle(category == .income ? .green : .red)
                        .font(.title3)
                        .bold()
                        .padding(10)
                        .background(category == .income ? Color.green.opacity(0.25) : Color.red.opacity(0.25) , in: .circle)
                    
                    VStack(alignment: .leading) {
                        Text(category == .income ? "Income" : "Expense").foregroundStyle(.white).font(.subheadline).bold().frame(width: 80, alignment: .leading)
                        
                        Text((category == .income ? CurrencyHelper.formatCurrency(amount: incomeAmount, countryCode: currencyViewModel.currency) : CurrencyHelper.formatCurrency(amount: expenseAmount, countryCode: currencyViewModel.currency)) ?? "")
                            .foregroundStyle(.white)
                            .font(.title3)
                            .bold()
                            
                        
                    }
                    Spacer()
                }.padding().overlay(
                    RoundedRectangle(cornerRadius: 10) // Use RoundedRectangle for rounded corners
                        .stroke(lineWidth: 2) // Set the border line width
                        .foregroundColor(.white) // Change the border color to blue (or any color you prefer)
                ).background(Color.customGray, in: .rect(cornerRadius: 10)).padding(.horizontal)
                
                
                
            }
        }
        
    }
    
    @ViewBuilder
    func monthlyBudget() -> some View {
        VStack {
            HStack {
                Text("Monthly Budget").foregroundStyle(.white).font(.title).bold()
                Spacer()
            }
            HStack{
                RoundedRectangle(cornerRadius: 10).frame(height: 3).foregroundStyle(.white)
            }
            HStack {
                Text("$ 1024").foregroundStyle(.white).font(.title).bold().frame(width: 100,alignment: .leading)
                Spacer()
                Text("/").foregroundStyle(.white).font(.title).bold().frame(width: 50,alignment: .center)
                Spacer()
                Text("$ 4000").foregroundStyle(.white).font(.title).bold().frame(width: 100,alignment: .trailing)
            }
        }.padding().background(Color.customGray, in: .rect(cornerRadius: 10)).padding(.horizontal)
    }
    
    
    
    
    
    @ViewBuilder
    private func segments() -> some View {
        HStack {
            ForEach(Segments.allCases,id:\.rawValue) { segment in
                
                Button {
                    withAnimation(.smooth){
                        self.segment = segment
                    }
                }
            label:{
                Text("\(segment.rawValue)")
                    .bold()
                    .frame(width: 67.67,alignment: .center)
                    .foregroundStyle(segment == self.segment ? .black : .white)
                    .padding()
                    .background {
                        if segment == self.segment {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.white)
                                .matchedGeometryEffect(id: "ACTIVETAB", in: animation)
                        }
                    }
                
            }

                if segment == .income || segment == .All {
                    Spacer()
                }

            }
        }
        .background(Color.customGray,in: .rect(cornerRadius: 10))
        .padding(.horizontal)
        .padding(.bottom)

    }
    
    func calculateTotalBalance(from transactions: [Transaction]) -> Double {
        var totalBalance: Double = 0.0
        
        for transaction in transactions {
            if transaction.transactionType == TransactionType.income.rawValue {
                totalBalance += transaction.amount
            } else if transaction.transactionType == TransactionType.expense.rawValue {
                totalBalance -= transaction.amount
            }
        }
        
        return totalBalance
    }
    
    func getCurrentWeekDates() -> (Date,Date) {
        let calendar = Calendar.current
        let now = Date()
        
        // Get the current year, month, and day component
        let yearMonthDayComponents = calendar.dateComponents([.year, .month, .day], from: now)
        let startOfDay = calendar.date(from: yearMonthDayComponents) ?? .now
            // Get the first day of the week according to the current calendar
            var startOfWeekComponents = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: startOfDay)
            startOfWeekComponents.weekday = calendar.firstWeekday // Set to the first day of the week according to the user's calendar settings
            let startOfWeek = calendar.date(from: startOfWeekComponents)!
            
            // Add 6 days to get the end of the week
            let endOfWeek = calendar.date(byAdding: .day, value: 6, to: startOfWeek)!
            
            return (startOfWeek,endOfWeek)
        
        
    }
    
    func getCurrentMonthDates() -> (Date,Date) {
        

        let calendar = Calendar.current
        let now = Date()

        // Find the start of the month
        let components = calendar.dateComponents([.year, .month], from: now)
        let startOfMonth = calendar.date(from: components)!

        // Find the end of the month by adding one month to the start of the month and subtracting one day
        let endOfMonth = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth)!

        return (startOfMonth,endOfMonth)
        

    }
    
    func getCurrentYearDates() -> (Date,Date) {
        

        let calendar = Calendar.current
        let now = Date()

        // Extract the year component from the current date
        let yearComponent = calendar.dateComponents([.year], from: now)

        // Calculate the start of the year
        let startOfYear = calendar.date(from: DateComponents(year: yearComponent.year, month: 1, day: 1))!

        // Calculate the end of the year
        let endOfYear = calendar.date(from: DateComponents(year: yearComponent.year, month: 12, day: 31))!

        return (startOfYear,endOfYear)

    }
}


#Preview {
    FinancialDashboardView()
        .modelContainer(for: Transaction.self, inMemory: true)
}


