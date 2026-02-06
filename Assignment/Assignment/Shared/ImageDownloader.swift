//
//  ImageDownloader.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

actor ImageDownloader {
    static let shared = ImageDownloader()
    
    private let cache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 100
        cache.totalCostLimit = 1024 * 1024 * 100
        return cache
    }()
    
    private var activeDownloads: [URL: Task<UIImage, Error>] = [:]

    func image(from url: URL) async throws -> UIImage {
        if let cachedImage = cache.object(forKey: url.absoluteString as NSString) {
            return cachedImage
        }

        if let existingTask = activeDownloads[url] {
            return try await existingTask.value
        }

        let task = Task {
            let (data, _) = try await URLSession.shared.data(from: url)
            guard let image = UIImage(data: data) else {
                throw URLError(.cannotDecodeContentData)
            }
            return image
        }

        activeDownloads[url] = task

        do {
            let image = try await task.value
            cache.setObject(image, forKey: url.absoluteString as NSString)
            activeDownloads[url] = nil
            return image
        } catch {
            activeDownloads[url] = nil
            throw error
        }
    }
    
    func clearCache() {
        cache.removeAllObjects()
    }
    
    func cancelDownload(for url: URL) {
        activeDownloads[url]?.cancel()
        activeDownloads[url] = nil
    }
}
