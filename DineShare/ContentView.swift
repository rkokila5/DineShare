    //
    //  ContentView.swift
    //  DineShare
    //
    //  Created by Kokila on 01/05/26.
    //

import SwiftUI

struct ContentView: View {
    @State private var billAmount : Double? = nil
    @State private var numberOfPeople = 1
    @State private var tipPercentage = 0.0
    
    var tipValue: Double {
        (billAmount ?? 0) * Double(tipPercentage) / 100
    }
    var totalAmount: Double {
        (billAmount ?? 0) + tipValue
    }
    var perPerson: Double {
        totalAmount / Double(numberOfPeople)
    }
    var body: some View {
        
        NavigationStack{
            Form{
                Section("Bill Details"){
                    HStack {
                        Text("Bill Amount:")
                        Spacer()
                        TextField("0.00", value: $billAmount, format: .currency(code: "USD"))
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.decimalPad)
                    }
                    HStack{
                        Text("No. of People:")
                        Spacer()
                        TextField("1", value: $numberOfPeople, format: .number)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.decimalPad)
                            
                    }
                    HStack{
                        Text("Tip: \(Int(tipPercentage))%")
                        Slider(value: $tipPercentage, in: 0...25, step: 1)
                    }
                }
                Section("Summary") {
                    HStack{
                        Text("Tip Amount:")
                        Spacer()
                        Text(tipValue, format: .currency(code: "USD"))
                    }
                    HStack{
                        Text("Total Amount:")
                        Spacer()
                        Text(totalAmount, format: .currency(code: "USD"))
                    }
                    HStack{
                        Text("Split per person:")
                        Spacer()
                        Text(perPerson, format: .currency(code: "USD"))
                    }
                }
            }
            .scrollDismissesKeyboard(.immediately)
            .navigationTitle("Dine Share")
        }
    }
}
#Preview {
    ContentView()
}
