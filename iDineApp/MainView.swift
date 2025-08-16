//
//  MainView.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Label("Menu", systemImage: "list.dash")
                }
            OrderView()
                .tabItem {
                    Label("Order", systemImage: "pencil.and.list.clipboard")
                }
        }
    }
}

#Preview {
    MainView()
}
