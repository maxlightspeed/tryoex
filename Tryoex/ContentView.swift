//
//  ContentView.swift
//  Tryoex
//
//  Created by shreenidhi vm on 21/02/24.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    @State var tabIndex: Int = 0
    @Namespace private var animation
    @State var showAddTransactionView: Bool = false
    @ObservedObject var  currencyViewModel:CurrencyViewModel = CurrencyViewModel()
    var body: some View {
        
        NavigationStack{
            VStack{
                
                    
                        switch tabIndex{
                        case 0: FinancialDashboardView()
                        case 1: DetailedTransactionView()
                        case 3: MonthlyBudgetView()
                        case 4: SettingsManagerView()
                            
                        default:
                            EmptyView()
                        }
                        Spacer()
                    
                        
                    
                
          
                tabBar()
            
                

            }
            .ignoresSafeArea(.keyboard)
            .background(Color.customBlack)
                .fullScreenCover(isPresented: $showAddTransactionView, content: {
                    AddTransactionView()
                })
                .onAppear {
                   
                    
                }
        }
        .environmentObject(currencyViewModel)
          
        }
    
    @ViewBuilder
    func tabBar() -> some View {
        HStack(alignment: .center) {
            
            ForEach(0..<5) { index in
                if index != 2{
                    Button {
                        
                        withAnimation(.snappy){
                                tabIndex = index
                            }
                        
                    }label:{
                        ZStack{
                            if tabIndex == index {
                                RoundedRectangle(cornerRadius: 10).frame(height: 3).foregroundStyle(.customPurple).offset(y: -20).bold()
                                    .matchedGeometryEffect(id: "tab", in: animation)
                            }
                            Image(systemName: iconNames[index]).font(.title3).foregroundStyle(.white).opacity(tabIndex == index ? 1 : 0.5).bold()
                        }
                        .frame(width: 60)
                        
                    }
                }else {
                    Button {
                        showAddTransactionView = true
                    }label:{
                        ZStack{
                            Image(systemName: iconNames[index]).font(.title3).foregroundStyle(.tabBar).bold().padding(5).background(Color.white, in: .rect(cornerRadius: 10))
                        }
                        .frame(width: 60)
                    }
                }
                if index > -1 && index < 4{
                    Spacer()
                }
            }
            
        }
        .padding(.vertical,10)
            .padding(.horizontal).background(Color("tabBarColor")).ignoresSafeArea(edges: .bottom)
            
    }
    }

    


#Preview {
    ContentView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
