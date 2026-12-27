import Foundation

struct NowPlaying: Codable, Hashable {
    var title: String
    var artist: String
    var album: String
    var artworkURL: URL?
    var isPlaying: Bool
    var updatedAt: Date

    static let sample = NowPlaying(
        title: "Бизнес вумен",
        artist: "Aarne, SLAVA MARLOW",
        album: "Spotify",
        artworkURL: nil,
        isPlaying: true,
        updatedAt: .now
    )
}
