//
//  ContentView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 04/03/26.
//

import SwiftUI

struct RouterView: View {
    @EnvironmentObject var nav: NavigationManager
    
    var body: some View {
        switch nav.current {
        case .mainMenu:
            MainMenuView()
        case .settings:
            SettingsView()
        }
    }
}
