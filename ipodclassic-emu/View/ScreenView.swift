//
//  ScreenView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 13/03/26.
//

import SwiftUI

struct ScreenView: View {
    
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(.screenFrame)
                .clipShape(RoundedRectangle(cornerSize: CGSize(width: 6, height: 6)))
            RouterView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(5)
        }
        .aspectRatio(4/3, contentMode: .fit)
        .clipped()
    }
}
