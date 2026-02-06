//
//  AppImageView.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import UIKit

final class AppImageView: UIImageView {
    private var downloadTask: Task<Void, Never>?

    func setImage(from urlString: String, placeholder: UIImage? = UIImage(systemName: "photo")) {
        downloadTask?.cancel()
        self.image = placeholder
        
        guard let url = URL(string: urlString) else { return }

        downloadTask = Task {
            let fetchedImage = try? await ImageDownloader.shared.image(from: url)
            if !Task.isCancelled {
                self.image = fetchedImage ?? UIImage(systemName: "photo.badge.exclamationmark")
            }
        }
    }

    func cancel() {
        downloadTask?.cancel()
        downloadTask = nil
    }
}
