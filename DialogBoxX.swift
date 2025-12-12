import SwiftUI

struct DialogBoxX: View {
    let text: String

    var body: some View {
        VStack(spacing: 12) {
            Text(text)
                .font(.system(size: 12))
            HStack {
                Button("OK") {}
                Button("Cancel") {}
                Button("Maybe") {}
            }
        }
        .padding()
        .frame(width: 280)
        .background(Color.gray.opacity(0.25))
    }
}
