import SwiftUI
import WidgetKit

struct ContentView: View {
    @State private var track = NowPlaying.sample

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.04, green: 0.08, blue: 0.16), .black],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack(spacing: 18) {
                Text("QIFIFY MUSIC")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .tracking(3)
                    .foregroundStyle(Color.cyan.opacity(0.9))
                Image(systemName: "waveform")
                    .font(.system(size: 54, weight: .light))
                    .foregroundStyle(.blue)
                    .shadow(color: .blue.opacity(0.6), radius: 16)
                Text("Native iOS Widget starter")
                    .font(.headline).foregroundStyle(.white)
                Text("The medium Home Screen widget is included. Spotify authorization and artwork handoff will be wired in the next stage.")
                    .multilineTextAlignment(.center)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.65))
                    .padding(.horizontal, 24)
                Button("Refresh Widget Preview") {
                    WidgetCenter.shared.reloadAllTimelines()
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
            }
            .padding()
        }
    }
}
