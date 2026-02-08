//
//  AppCoordinator.swift
//  WeatherInfoApp
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation
import UIKit
import Weather
import Network

final class AppCoordinator {
    private let window: UIWindow
    private let configuration = Configuration.acitvate
    private let navigationController = UINavigationController()
    private var weatherCoordinator: WeatherCoordinator?
    
    init(window: UIWindow) {
        self.window = window
    }
    
    @MainActor func start() {
        let httpClient = URLSessionHTTPClient(
            host: configuration.host
        )
        
        let coordinator = WeatherCoordinator(
            navigationController: navigationController,
            httpClient: httpClient,
            apiKey: configuration.apiKey
        )

        self.weatherCoordinator = coordinator
        coordinator.start()

        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
}
