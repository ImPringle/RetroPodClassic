//
//  ControllerView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 13/03/26.
//

import SwiftUI

struct ControllerView: View {
    
    @EnvironmentObject var input: InputManager
    
    var body: some View {
        GeometryReader { outerGeo in
            ZStack {
                GeometryReader { innerGeo in
                    let controlXHalf = innerGeo.size.width/2
                    let controlYHalf = innerGeo.size.height/2
                    @State var isSelectBtnPressed: Bool = false
                    Circle()
                        .fill(Color(.white)
                            .shadow(.inner(color: .black.opacity(0.5), radius: 1))
                        )
                        .onAppear {
                            input.setCenter(innerGeo.size)
                        }
                        .onChange(of: innerGeo.size) {
                            input.setCenter(innerGeo.size)
                        }
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged { value in
                                    input.onDragWheel(value)
                                }
                                .onEnded { value in
                                    input.onReleaseWheel(value)
                                }
                        )
                    
                    Circle()
                        .fill(LinearGradient(colors: input.isCenterPressed ? [.defaultSkinGradBot, .defaultSkinGradTop].reversed() : [.defaultSkinGradBot, .defaultSkinGradTop], startPoint: .top, endPoint: .bottom)
                            .shadow(.inner(color: .black.opacity(0.3), radius: 1))
                        )
                        .aspectRatio(1/1,contentMode: .fit)
                        .frame(width: innerGeo.size.width * 0.38)
                        .position(x: innerGeo.size.width/2, y: innerGeo.size.height/2)
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged{ _ in
                                    input.onPressCenter()
                                }
                                .onEnded { _ in
                                    input.onReleaseCenter()
                                }
                        )
                    
                    Image(systemName: "backward.fill")
                        .foregroundStyle(.gray)
                        .position(x: controlXHalf * 0.20, y: controlYHalf)

                    Image(systemName: "forward.fill")
                        .foregroundStyle(.gray)
                        .position(x: controlXHalf * 1.8, y: controlYHalf)

                    Text("MENU")
                        .foregroundStyle(.gray)
                        .position(x: controlXHalf, y: controlYHalf * 0.20)
                        .bold()

                    Image(systemName: "playpause.fill")
                        .foregroundStyle(.gray)
                        .position(x: controlXHalf, y: controlYHalf * 1.8)
                }
            }
            .aspectRatio(1/1,contentMode: .fit)
            .frame(width: outerGeo.size.height * 0.66)
            .position(x: outerGeo.size.width/2, y: outerGeo.size.height/2)
            
                
        }
    }
}
