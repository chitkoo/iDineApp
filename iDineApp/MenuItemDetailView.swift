//
//  MenuItemDetailView.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

struct MenuItemDetailView: View {
    let menuItem: MenuItem
    @EnvironmentObject var order : Order

    var body: some View {
        VStack {
            ZStack(alignment: .bottomTrailing) {
                Image(menuItem.mainImage)
                    .resizable()
                    .scaledToFit()
                Text(menuItem.photoCredit)
                    .font(.caption)
                    .padding(5)
                    .background(Color.black.opacity(0.2))
                    .foregroundStyle(.white)
                    .offset(x: -5, y: -5)
            }

            Text(menuItem.description)
                .font(.subheadline)
                .fontWeight(.light)
                .padding(.horizontal)

            Button("Order Item") {
                order.add(item: menuItem)
            }
                .buttonStyle(.borderedProminent)

            Spacer()
        }
        .navigationTitle(menuItem.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MenuItemDetailView(menuItem: MenuItem.example)
    }
}
