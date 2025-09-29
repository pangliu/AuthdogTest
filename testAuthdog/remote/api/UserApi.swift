//
//  UserApi.swift
//  testAuthdog
//
//  Created by hank Liu on 2025/9/26.
//

import Moya
import Foundation

enum UserApi {
    case getProfile
}

extension UserApi: TargetType {
    var baseURL: URL { URL(string: "https://your.api.base.url")! }
    
    var path: String {
        switch self {
        case .getProfile:
            return "/api/auth/profile"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .getProfile:
            return .get
        }
    }
    
    var task: Task { .requestPlain }
    
    var headers: [String : String]? { nil }
}
