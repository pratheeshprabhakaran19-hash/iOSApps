//
//  WeatherModel.swift
//  Weather
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

public struct WeatherModel: Codable, Sendable {
    public let weather: [WeatherCondition]
    public let main: MainWeather
    public let name: String
    public let cod: Int
}

public struct WeatherCondition: Codable, Sendable {
    public let main: String
    public let description: String
    public let icon: String
}

public struct MainWeather: Codable, Sendable {
    public let temp: Double
}
