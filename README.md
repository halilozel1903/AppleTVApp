# Apple TV App

[![CI](https://github.com/halilozel1903/AppleTVApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/AppleTVApp/actions/workflows/ci.yml)

Popular TV shows on the Apple TV, with a page for each show. Written in SwiftUI for tvOS.

| Popular shows | A show |
| :---: | :---: |
| <img src="docs/screenshots/shows.png" width="220" alt="Popular shows"> | <img src="docs/screenshots/show.png" width="220" alt="A show"> |

The screenshots show live data.

## How it works

- [`Show.swift`](AppleTVApp/Show.swift) reads the shows from [TVmaze](https://www.tvmaze.com/api), which needs no key, and keeps the 60 most popular of the first page.
- [`ShowsView.swift`](AppleTVApp/ShowsView.swift) puts the posters in a `LazyVGrid`. The `card` button style lifts the poster that has the focus and tilts it with the remote.
- `AsyncImage` loads the posters in the background, so moving through the grid stays smooth.

## Build

Open `AppleTVApp.xcodeproj` in Xcode 27 and run the app on tvOS 17 or later. There are no dependencies.

## License

[MIT](LICENSE). The data comes from [TVmaze](https://www.tvmaze.com) and is licensed under CC BY-SA 4.0.
