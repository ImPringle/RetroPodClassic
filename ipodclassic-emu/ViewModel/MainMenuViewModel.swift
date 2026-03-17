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
    
    func getSelection() -> Screen {
        switch focusedItem {
        case 6:
            return .settings
        default:
            return .settings
        }
    }
    
    
}

enum Selection: Hashable {
    case music
    case videos
    case photos
    case podcasts
    case extras
    case settings
    case shuffleSongs
    case nowPlaying
}
