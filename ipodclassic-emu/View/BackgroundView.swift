//
//  ContentView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 04/03/26.
//

import SwiftUI

struct BackgroundView: View {
    @State var sliderValue: Float = 50.0
    @State var selectedItem: Int = 0

    var body: some View {
        VStack {
            Spacer()
            
            ScreenView()
            
            Spacer()
            
            ControllerView()

            Spacer()
        }
        .padding()
        .background(
            LinearGradient(
                gradient: Gradient(colors: [.defaultSkinGradTop, .defaultSkinGradBot]),
                startPoint: .top,
                endPoint: .bottom
            )
            .shadow(.inner(color: .black.opacity(0.7), radius: 20))
        )
    }
}
