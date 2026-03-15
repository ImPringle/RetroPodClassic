//
//  ContentView.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 04/03/26.
//

import SwiftUI

func getButtonPressed(_ p: CGPoint, _ c: CGPoint) -> Int {
    var angle = atan2(p.y, p.x) + .pi/4
    if angle < 0 {
        angle += 2 * .pi
    }
    return Int(angle / (.pi/2))
}

func getSignedAngle(_ v0: CGPoint, _ v1: CGPoint) -> CGFloat {
    let cross: CGFloat = v0.x * v1.y - v0.y * v1.x
    let dot: CGFloat = v0.x * v1.x + v0.y * v1.y
    return atan2(cross, dot)
}

func toCenteredCoord(_ p: CGPoint, _ c: CGPoint) -> CGPoint {
    return CGPoint(x: p.x - c.x, y: c.y - p.y)
}

struct ContentView: View {
    @State var sliderValue: Float = 50.0
    @State var selectedItem: Int = 0

    var body: some View {
        VStack {
            Spacer()
            ZStack {
                Rectangle()
                    .fill(.screenFrame)
                    .clipShape(RoundedRectangle(cornerSize: CGSize(width: 6, height: 6)))
                Rectangle()
                    .fill(.white)
                    .padding(5)
                VStack {
                    Text("Music")
                        .foregroundStyle(selectedItem == 0 ? .white : .black)
                        .font(.title)
                        .padding(.horizontal)
                        .background(LinearGradient(colors: selectedItem == 0 ? [.selectedMenuBlueBot, .selectedMenuBlueTop] : [], startPoint: .bottom, endPoint: .top))
                    Text("Photos")
                        .foregroundStyle(selectedItem == 1 ? .white : .black)
                        .font(.title)
                        .padding(.horizontal)
                        .background(LinearGradient(colors: selectedItem == 1 ? [.selectedMenuBlueBot, .selectedMenuBlueTop] : [], startPoint: .bottom, endPoint: .top))
                    Text("Games")
                        .foregroundStyle(selectedItem == 2 ? .white : .black)
                        .font(.title)
                        .padding(.horizontal)
                        .background(LinearGradient(colors: selectedItem == 2 ? [.selectedMenuBlueBot, .selectedMenuBlueTop] : [], startPoint: .bottom, endPoint: .top))
                    Text("Settings")
                        .foregroundStyle(selectedItem == 3 ? .white : .black)
                        .font(.title)
                        .padding(.horizontal)
                        .background(LinearGradient(colors: selectedItem == 3 ? [.selectedMenuBlueBot, .selectedMenuBlueTop] : [], startPoint: .bottom, endPoint: .top))
                    
                }
//                Slider(value: $sliderValue, in: 0...100)
            }
            .aspectRatio(4/3, contentMode: .fit)
            
            Spacer()
            GeometryReader { geo in
                ZStack {
                    GeometryReader { controlGeo in
                        let controlXHalf = controlGeo.size.width/2
                        let controlYHalf = controlGeo.size.height/2
                        let center: CGPoint = CGPoint(x: controlXHalf, y: controlYHalf)
                        var lastLocation: CGPoint? = nil
                        var lastAngle: CGFloat = 0.0
                        var totalRotation: CGFloat = 0.0
                        var screenLocation: CGPoint? = nil
                        var isSelectBtnPressed: Bool = false
                        
                        
                        Circle()
                            .fill(Color(.white)
                                .shadow(.inner(color: .black.opacity(0.5), radius: 1))
                            )
                            .gesture(
                                DragGesture(minimumDistance: 0)
                                    .onChanged { value in
                                        screenLocation = toCenteredCoord(value.location, center)
                                        
                                        if let last = lastLocation {
                                            lastAngle = getSignedAngle(last, screenLocation!)
                                            totalRotation += -lastAngle
//                                            print(totalRotation)
                                        }
                                        
                                        
//                                        print(getButtonPressed(screenLocation, center))
                                        
                                        if (totalRotation >= 1) {
                                            sliderValue += 2
                                            
                                            if (selectedItem < 3) {
                                                selectedItem += 1
                                            }
                                            
                                            totalRotation = 0.0
                                        } else if (totalRotation <= -1) {
                                            sliderValue -= 2
                                            
                                            if (selectedItem > 0) {
                                                selectedItem -= 1
                                            }
                                            
                                            totalRotation = 0.0
                                        }
                                        
                                        
                                        lastLocation = screenLocation
                                    }
                                    .onEnded { _ in
                                        if (totalRotation < 0.1) {
                                            print(getButtonPressed(screenLocation!, center))
                                        }
                                        
                                        lastAngle = 0.0
                                        lastLocation = nil
                                        totalRotation = 0.0
                                        screenLocation = nil
                                    }
                                    
                            )
                        
                        Circle()
                            .fill(LinearGradient(colors: isSelectBtnPressed ? [.defaultSkinGradTop, .defaultSkinGradBot] : [.defaultSkinGradBot, .defaultSkinGradTop], startPoint: .top, endPoint: .bottom)
                                .shadow(.inner(color: .black.opacity(0.3), radius: 1))
                            )
                            .aspectRatio(1/1,contentMode: .fit)
                            .frame(width: controlGeo.size.width * 0.38)
                            .position(x: controlGeo.size.width/2, y: controlGeo.size.height/2)
                            .gesture(
                                DragGesture(minimumDistance: 0)
                                    .onChanged{ value in
                                        if !isSelectBtnPressed{
                                            isSelectBtnPressed = true
                                            print("select button pressed")
                                        }
                                    }
                                    .onEnded { _ in
                                        isSelectBtnPressed = false
                                        print("select button released")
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
                .frame(width: geo.size.height * 0.66)
                .position(x: geo.size.width/2, y: geo.size.height/2)
                
                    
            }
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
