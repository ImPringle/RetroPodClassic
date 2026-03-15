//
//  ipodclassic_emuApp.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 04/03/26.
//

import SwiftUI

@main
struct ipodclassic_emuApp: App {
    
    @StateObject var input = InputManager()
    
    var body: some Scene {
        WindowGroup {
            BackgroundView()
                .environmentObject(input)
        }
    }
}
