import SwiftUI

struct FakeProgressBar: View {
    @State private var value: Double = 0

    var body: some View {
        ProgressView(value: value)
            .onAppear {
                Timer.scheduledTimer(withTimeInterval: 0.4, repeats: true) { _ in
                    let delta = Double.random(in: -0.1...0.3)
                    value = min(max(value + delta, 0), 1)
                }
            }
    }
}
