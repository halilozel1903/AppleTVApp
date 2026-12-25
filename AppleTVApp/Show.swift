import Foundation

/// A TV show from https://www.tvmaze.com/api
struct Show: Decodable, Identifiable, Hashable, Sendable {
    struct Image: Decodable, Hashable, Sendable {
        let medium: URL
        let original: URL
    }

    struct Rating: Decodable, Hashable, Sendable {
        let average: Double?
    }

    let id: Int
    let name: String
    let genres: [String]
    let premiered: String?
    let rating: Rating
    let image: Image?
    let summary: String?
    /// How popular the show is on TVmaze, from 0 to 100.
    let weight: Int

    /// For example "2008, Drama, Crime, rated 9.2".
    var details: String {
        var parts = [premiered.map { String($0.prefix(4)) }].compactMap(\.self) + genres
        if let average = rating.average { parts.append("rated \(average)") }
        return parts.joined(separator: ", ")
    }

    /// The summary without its HTML tags.
    var plainSummary: String {
        (summary ?? "")
            .replacing(/<[^>]+>/, with: "")
            .replacingOccurrences(of: "&amp;", with: "&")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

/// Reads shows from TVmaze, which needs no key.
struct ShowService: Sendable {
    func popularShows() async throws -> [Show] {
        let url = URL(string: "https://api.tvmaze.com/shows?page=0")!
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
        let shows = try JSONDecoder().decode([Show].self, from: data)
        return Array(shows.filter { $0.image != nil }.sorted { $0.weight > $1.weight }.prefix(60))
    }
}
