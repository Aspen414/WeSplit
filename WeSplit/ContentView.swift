//
//  ContentView.swift
//  WeSplit
//
//  Created by Aspen on 10/22/25.
//

import SwiftUI

// Builds Out What Will Be Needed.

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    @FocusState private var amountIsFocused: Bool
    
// Lets You Build Out Tips
    
    let tipPercentages = [10, 15, 20, 25, 50, 0]
    
// Calculates How Much Each Person Pays For The Tip
    
    var totalPerPerson: Double {
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        
// Calculates Total Value Of Bill
        
        let tipValue = checkAmount / 100 * tipSelection
        let Total = checkAmount + tipValue
        let amountPerPerson = Total / peopleCount
        
// Tells you How Much Ech Person Needs To Pay
        
        return amountPerPerson
    }
// This Starts Bilding Out The Visual Part Of The App.
// Tells You The Total
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Amount", value: $checkAmount, format:
                        .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
// Lets Youu Select The Number Of People Splitting The Bill.
                    
                    Picker("Number of people", selection: $numberOfPeople) {
                        ForEach(2..<100) {
                            Text("\($0) people")
                        }
                    }
                }
                
// Lets You Select How Much To Leave For A Tip (And Adds To Total??)
                
                Section("How much tip do you want to leave?") {
                    Picker("Tip percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self) {
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
// Tells How Much Each Person Will Pay
                
                Section("Amount per person") {
                    Text(totalPerPerson, format:
                        .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle("WeSplit")
            .toolbar {
                if amountIsFocused {
                    Button("Done") {
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}


