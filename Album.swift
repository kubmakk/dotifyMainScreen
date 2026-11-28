import Foundation

public struct Album: Identifiable, Hashable, Codable {
    public let id: UUID
    public var title: String
    public var artist: String
    public var image: String

    public init(id: UUID = UUID(), title: String, artist: String, image: String) {
        self.id = id
        self.title = title
        self.artist = artist
        self.image = image
    }
}

public struct Track: Identifiable, Hashable, Codable {
    public let id: UUID
    public var name: String
    public var duration: TimeInterval
    public var artist: String
    public var image: String

    public init(id: UUID = UUID(), name: String, duration: TimeInterval, artist: String, image: String) {
        self.id = id
        self.name = name
        self.duration = duration
        self.artist = artist
        self.image = image
    }
}
