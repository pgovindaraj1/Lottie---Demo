//
//  ContentView.swift
//  Lottie-Demo
//
//  Created by Prashanth Govindaraj on 5/3/26.
//

import SwiftUI
import Lottie

// Reproduces issue #2679:
// On iOS 26, when LottieAnimationLayer uses the automatic rendering engine,
// addSublayer() inside makeAnimationLayer() causes Core Animation to synchronously
// call display() on the new sublayer before addSublayer returns.
// display() → setupAnimation throws → automaticEngineLayerDidSetupAnimation →
// re-entrant makeAnimationLayer() destroys rootAnimationLayer → EXC_BAD_ACCESS.
//
// The automatic engine triggers this by attempting Core Animation first,
// then falling back to Main Thread — the fallback is the re-entrant call.
struct ContentView: View {
    var body: some View {
        LottieView(animation: .named("loading"))
            .configure { animationView in
                // Force the automatic engine (default), which attempts CoreAnimation
                // first and falls back to MainThread — this re-entrancy is the crash.
                animationView.configuration = LottieConfiguration(
                    renderingEngine: .automatic
                )
            }
            .looping()
            .animationSpeed(0.3)
            .frame(width: 200, height: 200)
    }
}

#Preview {
    ContentView()
}
