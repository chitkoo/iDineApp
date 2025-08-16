//
//  OrderView.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var order: Order

    func deleteItem(at offset: IndexSet) {
        order.items.remove(atOffsets: offset)
    }

    func priceWithQuantity(for item: MenuItem) -> Int {
        return item.price * item.quantity
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(order.items) { item in

                        HStack {
                            Text(item.name)
                            if item.quantity > 1 {
                                Text(" x \(item.quantity)")
                            }
                            Spacer()
                            Text("$\(priceWithQuantity(for: item))")
                                .fontWeight(.bold)
                        }
                    }
                    .onDelete(perform: deleteItem)
                }

                if order.items.isEmpty {
                    Text("Your Order is Empty!")
                }

                Section {
                    NavigationLink("Place Order") {
                        CheckOutView()
                    }
                }.disabled(order.items.isEmpty)
            }
            .navigationTitle("Order")
            .toolbar {
                EditButton()
            }
        }
    }
}

#Preview {
    OrderView()
        .environmentObject(Order())
}
