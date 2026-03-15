//
//  MainMenuViewModel.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 14/03/26.
//
import Combine

class MainMenuViewModel: ObservableObject {
    @Published var focusedItem: Int = 0
    
    func handleInput(_ oldVal: Int, _ newVal: Int) {
        if newVal != 0 {
            focusedItem += (newVal - oldVal)
            if (focusedItem > 7) {
                focusedItem = 0
            } else if (focusedItem < 0) {
                focusedItem = 7
            }
            print("FOCUSED ITEM: \(focusedItem)")
        }
    }
}
