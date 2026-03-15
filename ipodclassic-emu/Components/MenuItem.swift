//
//  MenuItem.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 14/03/26.
//

import SwiftUI

struct MenuItem: View {
    var title: String
    var isFocused: Bool = false
    var body: some View {
        HStack {
            Text("\(title)")
                .bold()
                .foregroundStyle(isFocused ? .white : .black)
            Spacer()
            if (isFocused) {
                Image(systemName: "chevron.right")
                    .bold()
                    .foregroundStyle(.white)
            }
        }
        .padding(5)
        .background(isFocused ? LinearGradient(colors: [.selectedMenuBlueTop, .selectedMenuBlueBot], startPoint: .top, endPoint: .bottom) : LinearGradient(colors: [], startPoint: .top, endPoint: .bottom))
    }
}
