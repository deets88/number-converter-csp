//
//  AdvancedModeView.swift
//  numberConverter
//
//  Created by aditya on 3/2/2025.

import SwiftUI

struct AdvancedModeView: View {
    @State private var inputBase: String = "2"
    @State private var outputBase: String = "10"
    @State private var inputValue: String = ""
    @State private var outputValue: String = ""

    let numberBases = Array(2...10).map { "\($0)" }

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                HStack(spacing: 20) {
                    AdvancedPickerSection(title: "From Base", selection: $inputBase, options: numberBases)
                    AdvancedPickerSection(title: "To Base", selection: $outputBase, options: numberBases)
                }
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Enter Value")
                        .font(.headline)
                        .foregroundColor(.primary)
                    TextField("Enter value", text: $inputValue)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .keyboardType(.default)
                        .frame(maxWidth: .infinity)
                }
                .padding(.horizontal)

                Text("➡️")
                    .font(.largeTitle)
                    .padding(.vertical, 10)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Converted Value")
                        .font(.headline)
                        .foregroundColor(.primary)
                    TextField("Output", text: $outputValue)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .disabled(true)
                        .frame(maxWidth: .infinity)
                }
                .padding(.horizontal)

                Spacer()

                Button(action: convertValue) {
                    Text("Convert")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(LinearGradient(gradient: Gradient(colors: [Color.red, Color.orange]), startPoint: .leading, endPoint: .trailing))
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .padding(.top, 20)
            .navigationTitle("Advanced Mode")
            .background(Color(.systemGroupedBackground).edgesIgnoringSafeArea(.all))
        }
    }

    func convertValue() {
        guard let fromBase = Int(inputBase), let toBase = Int(outputBase) else {
            outputValue = "Invalid base"
            return
        }
        outputValue = convertBase(value: inputValue, fromBase: fromBase, toBase: toBase) ?? "Invalid conversion"
    }
}

struct AdvancedPickerSection: View {
    let title: String
    @Binding var selection: String
    let options: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            Picker(title, selection: $selection) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
            .pickerStyle(MenuPickerStyle())
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .frame(maxWidth: .infinity)
        }
    }
}

func convertBase(value: String, fromBase: Int, toBase: Int) -> String? {
    guard let decimalValue = Int(value, radix: fromBase) else { return "Invalid input" }
    return convertDecimalToBase(decimalValue: decimalValue, toBase: toBase)
}

func convertDecimalToBase(decimalValue: Int, toBase: Int) -> String {
    var number = decimalValue
    var result = ""
    
    while number > 0 {
        let remainder = number % toBase
        result = String(remainder, radix: 10) + result
        number /= toBase
    }
    
    return result.isEmpty ? "0" : result
}
