//
//  Order.swift
//  iDine
//
//  Created by Paul Hudson on 27/06/2019.
//  Copyright © 2019 Hacking with Swift. All rights reserved.
//

import SwiftUI

class Order: ObservableObject {
    @Published var items = [MenuItem]()

    var total: Int {
        if items.count > 0 {
            return items.reduce(0) { $0 + $1.price * $1.quantity }
        } else {
            return 0
        }
    }

    func add(item: MenuItem) {
        let index = items.firstIndex(of: item) ?? -1
        if index != -1 {
            items[index].quantity += 1
        } else {
            items.append(item)
        }
    }

    func remove(item: MenuItem) {
        if let index = items.firstIndex(of: item) {
            items.remove(at: index)
        }
    }
}
