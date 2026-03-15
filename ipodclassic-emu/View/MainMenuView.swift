//
//  MainMenuView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 14/03/26.
//

import SwiftUI

struct MainMenuView: View {
    @StateObject var vm: MainMenuViewModel = MainMenuViewModel()
    @EnvironmentObject var input: InputManager
    
    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text("iPod")
                        .bold()
                    Spacer()
                    Image(systemName: "play.fill")
                        .foregroundStyle(.blue)
                    Image(systemName: "battery.100percent")
                        .foregroundStyle(.green)
                }
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .background(LinearGradient(colors: [.defaultSkinGradTop, .defaultSkinGradBot], startPoint: .top, endPoint: .bottom))
                
                VStack(spacing: 0) {
                    MenuItem(title: "Music", isFocused: vm.focusedItem == 0)
                    MenuItem(title: "Videos", isFocused: vm.focusedItem == 1)
                    MenuItem(title: "Photos", isFocused: vm.focusedItem == 2)
                    MenuItem(title: "Podcasts", isFocused: vm.focusedItem == 3)
                    MenuItem(title: "Extras", isFocused: vm.focusedItem == 4)
                    MenuItem(title: "Settings", isFocused: vm.focusedItem == 5)
                    MenuItem(title: "Shuffle Songs", isFocused: vm.focusedItem == 6)
                    MenuItem(title: "Now Playing", isFocused: vm.focusedItem == 7)
                    Spacer()
                }
                .frame(maxHeight: .infinity)
            }
            .frame(maxWidth: .infinity)
            VStack {
                switch (vm.focusedItem) {
                case 0:
                    Image(systemName: "music.note.square.stack")
                        .font(.system(size: 67))
                        .foregroundStyle(.pink)
                        .bold()
                case 1:
                    Image(systemName: "video")
                        .font(.system(size: 67))
                        .foregroundStyle(.purple)
                        .bold()
                case 2:
                    Image(systemName: "photo.stack")
                        .font(.system(size: 67))
                        .foregroundStyle(.yellow)
                        .bold()
                case 3:
                    Image(systemName: "apple.podcasts.pages")
                        .font(.system(size: 67))
                        .foregroundStyle(.purple)
                        .bold()
                case 4:
                    Image(systemName: "plus.app")
                        .font(.system(size: 67))
                        .foregroundStyle(.green)
                        .bold()
                case 5:
                    Image(systemName: "gearshape")
                        .font(.system(size: 67))
                        .foregroundStyle(.gray)
                        .bold()
                case 6:
                    Image(systemName: "shuffle")
                        .font(.system(size: 67))
                        .foregroundStyle(.blue)
                        .bold()
                case 7:
                    Image(systemName: "play.tv")
                        .font(.system(size: 67))
                        .foregroundStyle(.pink)
                        .bold()
                default:
                    Image(systemName: "questionmark")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white
                .shadow(.inner(color: .black.opacity(0.3), radius: 20))
            )
            
        }
        .onChange(of: input.wheelStep) { oldVal, newVal in
            vm.handleInput(oldVal, newVal)
        }
         
    }
    
}
