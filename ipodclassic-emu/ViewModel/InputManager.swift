//
//  InputManager.swift
//  ipodclassic-emu
//
//  Created by Mario Zuniga on 13/03/26.
//

import SwiftUI
import Combine

class InputManager: ObservableObject {
    
    // local variables
    var inputCoords: CGPoint? = nil
    var center: CGPoint? = nil
    
    var lastLocation: CGPoint? = nil
    var totalRotation: CGFloat = 0.0
    var screenCoords: CGPoint? = nil
    
    @Published var wheelStep = 0
    @Published var isUpPressed: Bool = false
    @Published var isLeftPressed: Bool = false
    @Published var isRightPressed: Bool = false
    @Published var isDownPressed: Bool = false
    @Published var isCenterPressed: Bool = false
    
    
    // setters
    func setCenter(_ size: CGSize) {
        let cx = size.width / 2
        let cy = size.height / 2
        center = CGPoint(x: cx, y: cy)
    }
    
    // updaters
    func onDragWheel(_ value: DragGesture.Value) {
        screenCoords = toCenteredCoord(value.location, center!)
        if let last = lastLocation {
            let angle = getSignedAngle(last, screenCoords!)
            
            totalRotation += -angle
            wheelStep = Int(totalRotation)
        }
        lastLocation = screenCoords
    }
    
    func onReleaseWheel(_ value: _ChangedGesture<DragGesture>.Value) {
        if (totalRotation < 0.1) {
            triggerActionButtons(screenCoords!, center!)
        }
        lastLocation = nil
        totalRotation = 0.0
        screenCoords = nil
        wheelStep = 0
    }
    
    func onPressCenter() {
        if !isCenterPressed {
            isCenterPressed = true
            print("center button pressed")
        }
    }
    
    func onReleaseCenter() {
        isCenterPressed = false
        print("center button released")
    }
    
    func triggerActionButtons(_ p: CGPoint, _ c: CGPoint) {
        var angle = atan2(p.y, p.x) + .pi/4
        if angle < 0 {
            angle += 2 * .pi
        }
        let input = Int(angle / (.pi/2))
        
        switch (input) {
            
        case 0:
            isRightPressed.toggle()
            print("right pressed")
            break;
            
        case 1:
            isUpPressed.toggle()
            print("up pressed")
            break;
            
        case 2:
            isLeftPressed.toggle()
            print("left pressed")
            break;
            
        case 3:
            isDownPressed.toggle()
            print("down pressed")
            break;
            
        default:
            break;
        }
    }
    
    
    func toScreenCoords(_ p: CGPoint, _ c: CGPoint) -> CGPoint {
        return CGPoint(x: p.x - c.x, y: c.y - p.y)
    }
    
    func getSignedAngle(_ v0: CGPoint, _ v1: CGPoint) -> CGFloat {
        let cross: CGFloat = v0.x * v1.y - v0.y * v1.x
        let dot: CGFloat = v0.x * v1.x + v0.y * v1.y
        return atan2(cross, dot)
    }
    
    
}
