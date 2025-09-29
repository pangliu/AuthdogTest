//
//  PlatformApi.swift
//  testAuthdog
//
//  Created by hank Liu on 2025/9/26.
//

import Moya
import Foundation

enum PlatformApi {
    case getPlatformList
}

extension PlatformApi: TargetType {
    var baseURL: URL { URL(string: "https://your.api.base.url")! }
    
    var path: String {
        switch self {
        case .getPlatformList:
            return "/api/platforms"
        }
    }
    
    var method: Moya.Method { .get }
    
    var task: Task { .requestPlain }
    
    var headers: [String : String]? { nil }
}
