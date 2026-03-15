//
//  CounterView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 14/03/26.
//

import SwiftUI

struct CounterView: View {
    @StateObject var vm: CounterViewModel = CounterViewModel()
    @EnvironmentObject var input: InputManager
    
    var body: some View {
        Text("\(vm.counter)")
            .bold()
            .font(.title)
            .onChange(of: input.wheelStep) { oldVal, newVal in
                vm.handleInput(oldVal, newVal)
            }
    }
}
