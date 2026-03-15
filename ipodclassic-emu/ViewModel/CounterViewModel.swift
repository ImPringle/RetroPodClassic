//
//  CounterViewModel.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 14/03/26.
//

import Foundation
import Combine

class CounterViewModel: ObservableObject {
    @Published var counter: Int = 0
    
    func handleInput(_ oldVal: Int, _ newVal: Int) {
        if newVal != 0 {
            counter += (newVal - oldVal)
            print("[ COUNTER VALUE ] \(counter)")
        }
    }
}
