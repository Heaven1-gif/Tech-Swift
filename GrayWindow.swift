import SwiftUI

struct GrayWindow: View {
    @State private var snapshot: SystemSnapshot?
    @State private var message = "System idle."

    var body: some View {
        VStack(spacing: 0) {
            PixelMenuBar()

            VStack(alignment: .leading, spacing: 12) {
                Text("Tech-Swift Control Panel")
                    .font(.headline)

                Text(message)
                    .font(.system(size: 12))

                FakeProgressBar()

                HStack {
                    Button("Initialize") {
                        runSystem()
                    }
                    Button("Cancel") {}
                    Button("Help") {}
                }
            }
            .padding()
        }
        .frame(width: 520, height: 360)
        .background(Color.gray.opacity(0.2))
    }

    private func runSystem() {
        let json = SwiftGlue.bootSystem(memoryMb: 128)
        snapshot = SwiftGlue.decode(json: json)
        message = snapshot?.message ?? "Unknown response."
    }
}
