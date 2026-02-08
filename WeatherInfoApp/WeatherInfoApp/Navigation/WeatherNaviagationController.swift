//
//  WeatherNaviagationController.swift
//  WeatherInfoApp
//
//  Created by Pratheesh Prabhakaran on 1/28/26.
//

import Foundation
import UIKit

final class AppNavigationController: UINavigationController {

    override var shouldAutorotate: Bool {
        true
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        .all
    }
}
