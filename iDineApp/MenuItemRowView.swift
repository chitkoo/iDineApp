//
//  MenuItemRowView.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

struct MenuItemRowView: View {
    let menuItem: MenuItem

    let colors: [String: Color] = [
        "D": .blue, "G": .orange, "N": .gray, "S": .purple, "V": .green,
    ]

    var body: some View {
        HStack {
            Image(menuItem.thumbnailImage)

            VStack(alignment: .leading) {
                Text(menuItem.name)
                    .font(.headline)
                Text("$\(menuItem.price)")
            }

            Spacer()

            ForEach(menuItem.restrictions, id: \.self) {
                Text($0)
                    .font(.caption)
                    .fontWeight(.black)
                    .padding(5)
                    .background(colors[$0])
                    .clipShape(Circle())
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    MenuItemRowView(menuItem: MenuItem.example)
}
