import WidgetKit
import SwiftUI

struct QififyEntry: TimelineEntry {
    let date: Date
    let nowPlaying: NowPlaying
}

struct QififyProvider: TimelineProvider {
    func placeholder(in context: Context) -> QififyEntry {
        QififyEntry(date: .now, nowPlaying: .sample)
    }

    func getSnapshot(in context: Context, completion: @escaping (QififyEntry) -> Void) {
        completion(QififyEntry(date: .now, nowPlaying: .sample))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<QififyEntry>) -> Void) {
        // WidgetKit chooses the actual refresh time; it is not realtime playback polling.
        let entry = QififyEntry(date: .now, nowPlaying: .sample)
        completion(Timeline(entries: [entry], policy: .after(Date.now.addingTimeInterval(30 * 60))))
    }
}

struct QififyMusicWidgetView: View {
    let entry: QififyEntry

    private let blue = Color(red: 0.35, green: 0.65, blue: 1.0)

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(colors: [blue.opacity(0.35), .black.opacity(0.8)],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
                Image(systemName: "music.note")
                    .font(.system(size: 36, weight: .light))
                    .foregroundStyle(.white.opacity(0.85))
                    .shadow(color: blue, radius: 12)
            }
            .frame(width: 94, height: 94)

            VStack(alignment: .leading, spacing: 5) {
                Text("QIFIFY MUSIC")
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .tracking(1.7)
                    .foregroundStyle(blue)
                Text(entry.nowPlaying.title)
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                Text(entry.nowPlaying.artist)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.white.opacity(0.68))
                    .lineLimit(1)
                HStack(spacing: 5) {
                    Image(systemName: entry.nowPlaying.isPlaying ? "waveform" : "pause.fill")
                    Text(entry.nowPlaying.isPlaying ? "SPOTIFY · PLAYING" : "SPOTIFY · PAUSED")
                }
                .font(.system(size: 8, weight: .bold, design: .rounded))
                .tracking(0.6)
                .foregroundStyle(blue)
                .padding(.top, 3)
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .containerBackground(
            LinearGradient(colors: [Color(red: 0.07, green: 0.13, blue: 0.24),
                                   Color(red: 0.015, green: 0.025, blue: 0.06)],
                           startPoint: .topLeading, endPoint: .bottomTrailing),
            for: .widget
        )
    }
}

struct QififyMusicWidget: Widget {
    let kind = "QififyMusicWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QififyProvider()) { entry in
            QififyMusicWidgetView(entry: entry)
        }
        .configurationDisplayName("QIFIFY MUSIC")
        .description("A blue-glass Spotify now-playing widget.")
        .supportedFamilies([.systemMedium])
    }
}
