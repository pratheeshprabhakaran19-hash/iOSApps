//
//  ImageCache.swift
//  Utilities
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation
import UIKit

actor ImageCache {

    static let shared = ImageCache()

    private let cache = NSCache<NSURL, UIImage>()

    func image(for url: NSURL) -> UIImage? {
        cache.object(forKey: url)
    }

    func insert(_ image: UIImage, for url: NSURL) {
        cache.setObject(image, forKey: url)
    }
}
