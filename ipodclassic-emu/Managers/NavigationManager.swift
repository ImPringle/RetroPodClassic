//
//  NavigationManager.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 15/03/26.
//

import Combine

class NavigationManager: ObservableObject {
    @Published private(set) var stack: [Screen] = [.mainMenu]
    
    var current: Screen {
        stack.last!
    }
    
    func push(_ screen: Screen) {
        stack.append(screen)
    }
    
    func pop() {
        guard stack.count > 1 else { return }
        stack.removeLast()
    }
    
    func popToRoot() {
        stack = [stack.first!]
    }
}

enum Screen: Hashable{
    case mainMenu
    case settings
}
