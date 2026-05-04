import SwiftUI

struct GamePausePanel: View {
    let onPause: () -> Void

    var body: some View {
        VStack(spacing: 18) {
            Text("Session")
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)

            Button {
                onPause()
            } label: {
                VStack(spacing: 16) {
                    Image(systemName: "pause.fill")
                        .font(.system(size: 38, weight: .bold))

                    Text("Pause")
                        .font(.title3.weight(.bold))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 280)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Text("Pause anytime without losing progress.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .lineSpacing(3)

            Spacer()
        }
        .padding(22)
        .frame(width: 195, height: 560)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .overlay {
            RoundedRectangle(cornerRadius: 28)
                .stroke(.white.opacity(0.16), lineWidth: 1)
        }
    }
}
