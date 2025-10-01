//
//  EnvironmentTargetType.swift
//  testAuthdog
//
//  Created by hankliu on 2025/10/1.
//

import Moya
import Foundation

protocol EnvironmentTargetType: TargetType {}

extension EnvironmentTargetType {
    var baseURL: URL {
        guard let urlString = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String,
              let url = URL(string: urlString) else {
            fatalError("API_BASE_URL not set in Info.plist")
        }
        return url
    }
}
