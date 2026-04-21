//
//  FormView.swift
//  DoneTest
//
//  Created by Ishan Malviya on 20/04/26.
//

import SwiftUI

enum FormField: CaseIterable {
    case fullName, age, emailAddress, height, city, weight, phoneNumber
}

struct FormView: View {
    @State private var fullName: String = ""
    @State private var age: String = ""
    @State private var emailAddress: String = ""
    @State private var height: String = ""
    @State private var city: String = ""
    @State private var weight: String = ""
    @State private var phoneNumber: String = ""

    @FocusState private var focusedField: FormField?

    private var isNumberPadFocused: Bool {
        switch focusedField {
        case .age, .height, .weight, .phoneNumber: return true
        default: return false
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                TextField("Full Name", text: $fullName)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .fullName)

                TextField("Age", text: $age)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .age)

                TextField("Email Address", text: $emailAddress)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .emailAddress)

                TextField("Height (cm)", text: $height)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .height)

                TextField("City", text: $city)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .city)

                TextField("Weight (kg)", text: $weight)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .weight)

                TextField("Phone Number", text: $phoneNumber)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($focusedField, equals: .phoneNumber)
            }
            .padding()
        }
        .navigationTitle("Profile Form")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .keyboard) {
                if isNumberPadFocused {
                    HStack {
                        Spacer()
                        Button("Done") {
                            focusedField = nil
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationView {
        FormView()
    }
}
