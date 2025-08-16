//
//  CheckOutView.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

struct CheckOutView: View {
    let paymentList: [String] = ["Card", "PayPal", "Cash"]
    @State private var selectedPayment: String = "Cash"

    @State private var isCouponApplied: Bool = false
    @State private var couponCode: String = ""

    @FocusState private var isCouponfieldFocused: Bool
    @State private var isAlertShown = false

    let tipPercentages = [10, 15, 20, 25]
    @State private var selectedTipPercentage: Int = 10

    @EnvironmentObject var order: Order
    @Environment(\.dismiss) private var dismiss

    var totalPrice: String {
        let total = Double(order.total)
        let tip = total / 100 * Double(selectedTipPercentage)

        return (total + tip).formatted(.currency(code: "USD"))
    }

    var body: some View {
        Form {
            Section("Payment Method") {
                Picker("Select Payment", selection: $selectedPayment) {
                    ForEach(paymentList, id: \.self) {
                        Text($0)
                    }
                }

                Toggle("Apply Coupon", isOn: $isCouponApplied)

                if isCouponApplied {
                    TextField("Enter coupon code", text: $couponCode)
                        .keyboardType(.numberPad)
                        .lineLimit(1)
                        .focused($isCouponfieldFocused)
                }
            }

            Section("Tip") {
                Picker("Tip Percentage", selection: $selectedTipPercentage) {
                    ForEach(tipPercentages, id: \.self) {
                        Text("\($0)%")
                    }
                }
                .pickerStyle(.segmented)
                .padding(.vertical, 4)
            }

            Section("Total : \(totalPrice)") {
                Button("Checkout order") {
                    isAlertShown.toggle()
                }
            }
        }
        .navigationTitle("Confirm Order")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if isCouponfieldFocused {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") {
                        isCouponfieldFocused = false
                    }
                }
            }
        }
        .alert("Order Confirmed", isPresented: $isAlertShown) {
            Button("Order Again") {
                dismiss()
                order.items.removeAll(keepingCapacity: false)
            }
        }
        message: {
            Text("Your oder has been confirmed. Total price: \(totalPrice)")
        }
    }
}

#Preview {
    NavigationStack {
        CheckOutView()
            .environmentObject(Order())
    }
}
