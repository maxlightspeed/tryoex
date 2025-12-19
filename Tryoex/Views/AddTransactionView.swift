////
////  AddTransactionView.swift
////  DimeDash
////
////  Created by shreenidhi vm on 07/02/24.
////
//
import SwiftUI

struct AddTransactionView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State var value: String = ""
    @State var transactionType: TransactionType = .expense
    @State var selectedDate: Date = .now
    @State var note: String = "" 
    @State var expenseCategory: String =  "Food"
    @State var incomeCategory: String =  "Paycheck"
    
    @Namespace private var animation
    @State var errorInData: Bool = false
    var transactionToEdit: Transaction?
    var body: some View {
        VStack{
            ScrollView(.vertical){
                VStack {
                    
                    
                    
                    HStack {
                        Button {
                            dismiss()
                        }
                    label:{
                            Image(systemName: "xmark").font(.title3).foregroundStyle(.black).padding(10).background(Color.white,in: .circle).bold()
                        }
                            
                            
                        Spacer()
                        
                        Button {
                            hideKeyboard()
                        }label: {
                            Image(systemName: "keyboard.chevron.compact.down").font(.title3).foregroundStyle(.white).padding(10).bold()
                        }
                    }.padding()
                    HStack {
                        Spacer()
                        segments()
                        Spacer()
                    }
                    
                    
                    HStack {
                        
                        TextField("value", text: $value, prompt: Text("0.00").foregroundStyle(.gray)).font(.largeTitle).padding().background(Color.customGray,in: .rect(cornerRadius: 10)).submitLabel(.continue).keyboardType(.decimalPad).foregroundStyle(.white).bold()
                            .border(Color.red, width:  errorInData ? 2 : 0)
                        
                    }.padding(.horizontal)
                      
                    HStack {
                        TextField("note", text: $note, prompt: Text("Add Note").foregroundStyle(.gray)).font(.title3).padding().background(Color.customGray,in: .rect(cornerRadius: 10)).keyboardType(.default).foregroundStyle(.white).autocorrectionDisabled()
                    }.padding(.horizontal)
                        
                    HStack {
                        DatePicker(selection: $selectedDate,displayedComponents: .date) {
                            Text("Select date").font(.title2).bold()
                        }.tint(.white).preferredColorScheme(.dark)
                        Spacer()
                        
                    }.padding().background(Color.customGray, in: .rect(cornerRadius: 10)).padding(.horizontal)
                   
                    HStack {
                        if transactionType == .income{
                            Text("Category")
                                .foregroundColor(.white)
                                .bold()
                            Spacer()
                            Picker(selection: $incomeCategory) {
                                ForEach(Array(incomeCategories.enumerated()),id: \.element) { index,category in
                                    Text("\(incomeCategoriesDictionary[category] ?? "") \(category)")
                                        .tag(category)
                                        .foregroundColor(.white)
                                }
                            } label: {
                                Text("Category")
                                    .font(.title2).bold()
                                    .foregroundColor(.white)
                            }.tint(.white).bold()
                        }else if transactionType == .expense{
                            Text("Category")
                                .foregroundColor(.white)
                                .bold()
                            Spacer()
                            Picker(selection: $expenseCategory) {
                                ForEach(Array(expenseCategories.enumerated()),id: \.element) { index,category in
                                    Text("\(expeseCategoriesDictionary[category] ?? "") \(category)")
                                        .tag(category)
                                        .foregroundColor(.white)
                                }
                            } label: {
                                Text("Category")
                                    .font(.title2).bold()
                                    .foregroundColor(.white)
                            }.tint(.white).bold()
                        }

                    }.padding().background(Color.customGray, in: .rect(cornerRadius: 10)).padding(.horizontal)
                    
                    Spacer()
                    
                    HStack {
                        Button {
                            if let transactionToEdit {
                                let amountDouble:Double  = Double(value) ?? 0
                                if transactionType == .income{
                                    if note.isEmpty { note = incomeCategory }
                                    transactionToEdit.note = self.note
                                    transactionToEdit.amount = amountDouble
                                    transactionToEdit.transactionType = self.transactionType.rawValue
                                    transactionToEdit.date = self.selectedDate
                                    transactionToEdit.category = self.incomeCategory
                                } else if transactionType == .expense {
                                    if note.isEmpty { note = expenseCategory }
                                    transactionToEdit.note = self.note
                                    transactionToEdit.amount = amountDouble
                                    transactionToEdit.transactionType = self.transactionType.rawValue
                                    transactionToEdit.date = self.selectedDate
                                    transactionToEdit.category = self.expenseCategory
                                }
                            }else{
                                let amountDouble:Double  = Double(value) ?? 0
                                if transactionType == .income{
                                    if note.isEmpty { note = incomeCategory }
                                    let transaction = Transaction(note: note, amount: amountDouble, type: transactionType, date: selectedDate, category: incomeCategory)
                                    context.insert(transaction)
                                } else if transactionType == .expense {
                                    if note.isEmpty { note = expenseCategory }
                                    let transaction = Transaction(note: note, amount: amountDouble, type: transactionType, date: selectedDate, category: expenseCategory)
                                    context.insert(transaction)
                                }
                            }
                            
                            dismiss()
                        }label: {
                            Image(systemName: "checkmark").font(.largeTitle).bold().foregroundStyle(Color.customBlack).padding().background(Color.white,in: .rect(cornerRadius: 10))
                        }.disabled(errorInData)
                    }.padding(.horizontal)
                    
                    
                }
                
                
            }.background(Color.customBlack)
            
            
            
            
            
            
        }
        .onChange(of: value) { _, _ in
            if value.count > 9 {
                errorInData = true
            }else if value.count < 9 {
                errorInData = false
            }
        }
        .onAppear {
            if let transactionToEdit{
                value = String(transactionToEdit.amount)
                if transactionToEdit.transactionType == "Income" {
                    self.transactionType = .income
                    self.incomeCategory = transactionToEdit.category
                }else if transactionToEdit.transactionType == "Expense" {
                    self.transactionType = .expense
                    self.expenseCategory = transactionToEdit.category
                }
                selectedDate = transactionToEdit.date
                note = transactionToEdit.note
            }
        }
    }
    
    @ViewBuilder
    private func segments() -> some View {
        HStack {
            ForEach(TransactionType.allCases,id:\.rawValue) { transactionType in
            
                Button {
                    withAnimation(.smooth){
                        self.transactionType = transactionType
                    }
                }
            label:{
                             
                    HStack {
                        Image(systemName: transactionType == .income ? "arrow.up.right" :  "arrow.down.right")
                            .foregroundStyle( transactionType == .income ? .green :  .red)
                            .font(.title3)
                            .bold()
                            .padding(10)
                            .background(transactionType == .income ? Color.green.opacity(0.25) :  Color.red.opacity(0.25) , in: .circle)
                        Text(transactionType == .income ? "Income" :  "Expense")
                            .font(.title3)
                            .foregroundStyle(transactionType == self.transactionType ? .black : .white)
                            .bold()
                    }.frame(width: 136, height: 39, alignment: .center)
                    .padding()
                    .background {
                        if transactionType == self.transactionType {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.white)
                                .matchedGeometryEffect(id: "tab", in: animation)
                        }
                    }
                }
                    
                
                
                if transactionType == .income {
                    Spacer()
                }
                
                
                
            }
        }
        .background(Color.customGray,in: .rect(cornerRadius: 10))
        .padding(.horizontal)
        
        
    }
    
   
}

#Preview {
    ContentView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
