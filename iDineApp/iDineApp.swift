//
//  iDineAppApp.swift
//  iDineApp
//
//  Created by chitko on 16/08/2025.
//

import SwiftUI

@main
struct iDineApp: App {
    @StateObject var order = Order()
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(order)
        }
    }
}
