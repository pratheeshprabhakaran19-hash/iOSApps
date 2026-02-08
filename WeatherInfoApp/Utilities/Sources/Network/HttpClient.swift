//
//  HttpClient.swift
//  Utilities
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation

public protocol HTTPClient {
    func request<Response: Decodable & Sendable>(
        endpoint: EndPoints,
        responseType: Response.Type
    ) async throws -> Response
}
