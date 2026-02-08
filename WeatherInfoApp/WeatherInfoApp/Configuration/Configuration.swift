//
//  Configuration.swift
//  WeatherInfoApp
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation

struct Configuration {
    let host: String
    let apiKey: String
    
    static let acitvate =  Configuration(
        host: "api.openweathermap.org",
        apiKey: "333a8d3c4cd3a04bf407e7dc187b120e"
    )
}
