//
//  WeatherEndpoint.swift
//  Weather
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//


import Foundation
import Network

enum WeatherEndpoint {
    case city(name: String, apiKey: String)
    case coordinate(lat: Double, lon: Double, apiKey: String)
}

extension WeatherEndpoint: EndPoints {

    var path: String {
        "/data/2.5/weather"
    }

    var queryItems: [URLQueryItem]? {
        switch self {
        case .city(let name, let apiKey):
            return [
                URLQueryItem(name: "q", value: name),
                URLQueryItem(name: "units", value: "imperial"),
                URLQueryItem(name: "appid", value: apiKey)
            ]
        case .coordinate(let lat, let lon, let apiKey):
            return [
                URLQueryItem(name: "lat", value: "\(lat)"),
                URLQueryItem(name: "lon", value: "\(lon)"),
                URLQueryItem(name: "appid", value: apiKey)
            ]
        }
    }

    var method: HTTPMethod {
        .get
    }
    
    var body: Data? {
        nil
    }
}

