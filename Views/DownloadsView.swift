import SwiftUI
import PhotosUI

struct DownloadsView: View {
    @EnvironmentObject var downloads: VideoDownloadManager

    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            VStack {
                PhotosPicker(
                    selection: $selectedItem,
                    matching: .videos
                ) {
                    Label(
                        "Import video",
                        systemImage: "plus.circle.fill"
                    )
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.purple)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                .padding()

                if downloads.videos.isEmpty {
                    ContentUnavailableView(
                        "No videos",
                        systemImage: "video",
                        description: Text("Import videos from your photo library.")
                    )
                } else {
                    List(downloads.videos) { video in
                        HStack {
                            Image(systemName: "video.fill")
                                .foregroundStyle(.purple)

                            VStack(alignment: .leading) {
                                Text(video.title)
                                    .lineLimit(1)

                                Text(video.date, style: .date)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            ShareLink(
                                item: downloads.videoURL(for: video)
                            ) {
                                Image(systemName: "square.and.arrow.up")
                            }
                        }
                        .listRowBackground(MaterialTheme.surface)
                    }
                    .scrollContentBackground(.hidden)
                }

                Spacer()
            }
            .background(MaterialTheme.background)
            .navigationTitle("Downloads")
            .onChange(of: selectedItem) { newItem in
                guard let newItem else { return }

                Task {
                    await downloads.importVideo(newItem)
                    selectedItem = nil
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}