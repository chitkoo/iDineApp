//
//  ContentView.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

struct ContentView: View {
    let menu = Bundle.main.decode([MenuSection].self, from: "menu.json")

    var body: some View {
        NavigationStack {
            List {
                ForEach(menu) { section in
                    Section(section.name) {
                        ForEach(section.items) { item in
                            NavigationLink(value: item) {
                                MenuItemRowView(menuItem: item)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Menu")
            .navigationDestination(for: MenuItem.self) {
                item in MenuItemDetailView(menuItem: item)
            }
        }
    }
}

#Preview {
    ContentView()
}
