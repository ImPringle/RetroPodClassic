//
//  Settings.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 15/03/26.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var input: InputManager
    @EnvironmentObject var nav: NavigationManager
    var body: some View {
        VStack {
            Text("settings")
        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white)
        .onChange(of: input.isUpPressed) {
            nav.pop()
        }
    }
}
