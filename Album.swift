import Foundation

public struct Album: Identifiable, Hashable, Codable {
    public let id: UUID
    public var title: String
    public var artist: String
    public var artworkURL: URL?
    public var tracks: [Track]

    public init(id: UUID = UUID(), title: String, artist: String, artworkURL: URL? = nil, tracks: [Track] = []) {
        self.id = id
        self.title = title
        self.artist = artist
        self.artworkURL = artworkURL
        self.tracks = tracks
    }
}

public struct Track: Identifiable, Hashable, Codable {
    public let id: UUID
    public var name: String
    public var duration: TimeInterval

    public init(id: UUID = UUID(), name: String, duration: TimeInterval) {
        self.id = id
        self.name = name
        self.duration = duration
    }
}
