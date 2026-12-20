import SwiftUI
import PhotosUI

@MainActor
final class VideoDownloadManager: ObservableObject {
    @Published var videos: [Video] = []

    private var directory: URL {
        FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0].appendingPathComponent("Videos")
    }

    init() {
        loadVideos()
    }

    func importVideo(_ item: PhotosPickerItem) async {
        do {
            guard let data = try await item.loadTransferable(
                type: Data.self
            ) else {
                return
            }

            try FileManager.default.createDirectory(
                at: directory,
                withIntermediateDirectories: true
            )

            let ext = item.supportedContentTypes.first?
                .preferredFilenameExtension ?? "mov"

            let filename = UUID().uuidString + "." + ext
            let destination = directory.appendingPathComponent(filename)

            try data.write(to: destination)

            loadVideos()
        } catch {
            print("Video import error: \(error)")
        }
    }

    func loadVideos() {
        do {
            try FileManager.default.createDirectory(
                at: directory,
                withIntermediateDirectories: true
            )

            let files = try FileManager.default.contentsOfDirectory(
                at: directory,
                includingPropertiesForKeys: [.creationDateKey]
            )

            videos = files
                .filter {
                    ["mov", "mp4", "m4v"].contains(
                        $0.pathExtension.lowercased()
                    )
                }
                .map {
                    Video(
                        title: $0.deletingPathExtension().lastPathComponent,
                        filename: $0.lastPathComponent,
                        date: (try? $0.resourceValues(
                            forKeys: [.creationDateKey]
                        ).creationDate) ?? .now
                    )
                }
        } catch {
            print("Load error: \(error)")
        }
    }

    func videoURL(for video: Video) -> URL {
        directory.appendingPathComponent(video.filename)
    }
}