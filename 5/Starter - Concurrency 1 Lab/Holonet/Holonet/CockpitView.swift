//
//  CockpitView.swift
//  Holonet
//

import SwiftUI

struct CockpitView: View {
    @State private var tapCount = 0
    @State private var status = "Docked at Mos Eisley"

    var body: some View {
        VStack(spacing: 24) {
            Text(status)
                .font(.title2)
                .multilineTextAlignment(.center)

            Button("Tap Me (\(tapCount))") {
                tapCount += 1
            }
            .buttonStyle(.bordered)

            // Part 1: Add your async jump button here
            Button("Jump to Hyperspace") {
                status = "Jumping..."
                Task {
                    status = await jumpToHyperspace()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    func blockingJump() {
        status = "Jumping..."
        // Thread.sleep stops the main thread for 3 seconds.
        // Nothing on screen can change while it waits.
        Thread.sleep(forTimeInterval: 3)
        status = "Arrived at Tatooine"
    }

    // Part 1: Write jumpToHyperspace() here
    func jumpToHyperspace() async -> String {
        try? await Task.sleep(for: .seconds(3))
        return "Arrived at Tatooine"
    }
}

#Preview {
    CockpitView()
}
