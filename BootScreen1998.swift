import SwiftUI

struct BootScreen1998: View {
    @State private var progress: Double = 0
    @State private var showMain = false

    var body: some View {
        if showMain {
            GrayWindow()
        } else {
            VStack(alignment: .leading, spacing: 12) {
                Text("Tech-Swift BIOS v1.99")
                Text("Checking system memory...")
                ProgressView(value: progress)
                    .progressViewStyle(.linear)
                Text("Press F1 for Help (disabled)")
            }
            .font(.system(size: 12, design: .monospaced))
            .padding(24)
            .frame(width: 420, height: 180)
            .onAppear {
                simulateBoot()
            }
        }
    }

    private func simulateBoot() {
        Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { timer in
            progress += 0.15
            if progress >= 1 {
                timer.invalidate()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    showMain = true
                }
            }
        }
    }
}
