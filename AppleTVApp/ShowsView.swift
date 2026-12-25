import SwiftUI

struct ShowsView: View {
    @State private var shows: [Show] = []
    @State private var error: String?
    /// Goes up with "Try again" to load once more.
    @State private var attempt = 0

    private let columns = Array(repeating: GridItem(spacing: 48), count: 6)

    var body: some View {
        NavigationStack {
            ScrollView {
                if let error {
                    VStack(spacing: 32) {
                        Text(error)
                        Button("Try again") { attempt += 1 }
                    }
                } else if shows.isEmpty {
                    ProgressView()
                } else {
                    LazyVGrid(columns: columns, spacing: 56) {
                        ForEach(shows) { show in
                            NavigationLink(value: show) { Poster(url: show.image?.medium) }
                                .buttonStyle(.card)
                                .accessibilityLabel(show.name)
                        }
                    }
                    .padding(.vertical, 40)
                }
            }
            .navigationTitle("Popular Shows")
            .navigationDestination(for: Show.self, destination: ShowDetail.init)
            .task(id: attempt) { await load() }
        }
    }

    private func load() async {
        guard shows.isEmpty else { return }
        error = nil
        do {
            shows = try await ShowService().popularShows()
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }
}

struct ShowDetail: View {
    let show: Show

    var body: some View {
        HStack(alignment: .top, spacing: 80) {
            Poster(url: show.image?.original).frame(width: 520)
            VStack(alignment: .leading, spacing: 24) {
                Text(show.name).font(.title.bold())
                Text(show.details).foregroundStyle(.secondary)
                Text(show.plainSummary)
                Spacer()
                Text("Data from TVmaze.com").font(.caption).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(60)
    }
}

/// Loads the picture without blocking the screen. All posters are cut to the same shape.
private struct Poster: View {
    let url: URL?

    var body: some View {
        Color.gray.opacity(0.3)
            .aspectRatio(2 / 3, contentMode: .fit)
            .overlay {
                AsyncImage(url: url) { $0.resizable().scaledToFill() } placeholder: { ProgressView() }
            }
            .clipShape(.rect(cornerRadius: 12))
    }
}

#Preview {
    ShowsView()
}
