//  ContentView.swift
//  numberConverter

import SwiftUI

struct ContentView: View {
    @State private var inputType: String = "Decimal"
    @State private var outputType: String = "Decimal"
    @State private var inputValue: String = ""
    @State private var outputValue: String = ""
    
    let numberTypes = ["Decimal", "Binary", "Hexadecimal"]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // Input and Output Type Pickers
                HStack(spacing: 20) {
                    PickerSection(title: "From", selection: $inputType, options: numberTypes)
                    PickerSection(title: "To", selection: $outputType, options: numberTypes)
                }
                .padding(.horizontal)
                
                // Input Field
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
                
                // Conversion Arrow
                Text("➡️")
                    .font(.largeTitle)
                    .padding(.vertical, 10)
                
                // Output Field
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
                
                // Convert Button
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
                
                NavigationLink(destination: AdvancedModeView()) {
                                    Text("Advanced Mode")
                                        .font(.title2)
                                        .bold()
                                        .foregroundColor(.white)
                                        .padding()
                                        .frame(maxWidth: .infinity)
                                        .background(Color.green)
                                        .cornerRadius(12)
                                }
                                .padding(.horizontal)
                                .padding(.bottom, 20)
            }
            .padding(.top, 20)
            .navigationTitle("Number Converter")
            .background(Color(.systemGroupedBackground).edgesIgnoringSafeArea(.all))
            
            
        }
    }
    
    func convertValue() {
        if inputType == outputType {
            outputValue = inputValue
            return
        }
        
        switch (inputType, outputType) {
        case ("Decimal", "Binary"):
            outputValue = convertDecimalToBinary(value: inputValue)
        case ("Decimal", "Hexadecimal"):
            outputValue = convertDecimalToHex(value: inputValue)
        case ("Binary", "Decimal"):
            if let decimalValue = convertBinaryToDecimal(value: inputValue) {
                outputValue = "\(decimalValue)"
            } else {
                outputValue = "Invalid input"
            }
        case ("Binary", "Hexadecimal"):
            outputValue = convertBinaryToHex(value: inputValue) ?? "Invalid input"
        case ("Hexadecimal", "Decimal"):
            if let decimalValue = convertHexToDecimal(value: inputValue) {
                outputValue = "\(decimalValue)"
            } else {
                outputValue = "Invalid input"
            }
        case ("Hexadecimal", "Binary"):
            outputValue = convertHexToBinary(value: inputValue) ?? "Invalid input"
        default:
            outputValue = "Invalid conversion"
        }
    }
}

struct PickerSection: View {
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


#Preview {
    ContentView()
}



func convertDecimalToBinary(value: String) -> String {
    guard var number = Int(value) else { return "Invalid input" }
    var binary: [String] = []

    while number > 0 {
        binary.append(String(number % 2))
        number = number / 2
    }

    binary.reverse()
    return binary.joined()
}

func convertDecimalToHex(value: String) -> String {
    guard let number = Int(value) else { return "Invalid input" }
    return String(number, radix: 16).uppercased()
}

func convertBinaryToDecimal(value: String) -> Int? {
    guard value.allSatisfy({ $0 == "0" || $0 == "1" }) else { return nil }
    return Int(value, radix: 2)
}

func convertBinaryToHex(value: String) -> String? {
    guard value.allSatisfy({ $0 == "0" || $0 == "1" }) else { return nil }
    guard let decimalValue = Int(value, radix: 2) else { return nil }
    return String(decimalValue, radix: 16).uppercased()
}

func convertHexToBinary(value: String) -> String? {
    let hexCharacterSet = CharacterSet(charactersIn: "0123456789ABCDEFabcdef")
    guard value.rangeOfCharacter(from: hexCharacterSet.inverted) == nil else { return nil }
    
    var binaryString = ""
    
    for character in value {
        guard let decimalValue = Int(String(character), radix: 16) else { return nil }
        binaryString += String(decimalValue, radix: 2).padding(toLength: 4, withPad: "0", startingAt: 0)
    }
    
    return binaryString
}

func convertHexToDecimal(value: String) -> Int? {
    let hexCharacterSet = CharacterSet(charactersIn: "0123456789ABCDEFabcdef")
    guard value.rangeOfCharacter(from: hexCharacterSet.inverted) == nil else { return nil }
    
    return Int(value, radix: 16)
}
