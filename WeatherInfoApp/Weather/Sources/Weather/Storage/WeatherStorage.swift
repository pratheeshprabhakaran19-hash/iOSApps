//
//  WeatherStorage.swift
//  Weather
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation

protocol CityStorage {
    func save(city: String)
    func load() -> String?
}

final class WeatherStorage: CityStorage {

    private let key = "recentCity"

    func save(city: String) {
        UserDefaults.standard.set(city, forKey: key)
    }

    func load() -> String? {
        UserDefaults.standard.string(forKey: key)
    }
}

