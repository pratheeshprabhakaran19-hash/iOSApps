//
//  EndPoints.swift
//  Utilities
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation

public protocol EndPoints: Sendable {
    var path: String { get }
    var method: HTTPMethod { get }
    var queryItems: [URLQueryItem]? { get }
    var body: Data? { get }
}
