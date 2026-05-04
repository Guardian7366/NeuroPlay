import SwiftUI

struct GameHUDView: View {
    let instruction: String
    let score: Int
    let time: TimeInterval
    let accuracy: Double
    let feedbackMessage: String?
    let feedbackIsCorrect: Bool?
    let onPause: () -> Void

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 8) {
                Text(instruction)
                    .font(.headline)
                    .fontWeight(.bold)

                Divider()

                Text("Score: \(score)")
                Text("Time: \(Int(time))")
                Text("Accuracy: \(Int(accuracy * 100))%")

                if let feedbackMessage {
                    Text(feedbackMessage)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(feedbackIsCorrect == true ? .green : .red)
                        .transition(.opacity.combined(with: .scale))
                }
            }
            .font(.body)
            .padding(16)
            .frame(width: 360, alignment: .leading)
            .background(.thinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            Spacer()

            Button("Pause") {
                onPause()
            }
            .font(.headline)
            .buttonStyle(.borderedProminent)
            .padding(.top, 4)
        }
        .padding(.top, 8)
        .padding(.horizontal, 24)
        .animation(.easeOut(duration: 0.15), value: feedbackMessage)
    }
}
