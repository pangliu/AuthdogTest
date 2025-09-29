//
//  AuthApi.swift
//  testAuthdog
//
//  Created by hank Liu on 2025/9/26.
//

import Moya
import Foundation

enum AuthApi {
    case googleLogin(request: GoogleSsoRequest)
}

extension AuthApi: TargetType {
    var baseURL: URL { URL(string: "https://your.api.base.url")! }
    
    var path: String {
        switch self {
        case .googleLogin:
            return "/api/auth/google"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .googleLogin:
            return .post
        }
    }
    
    var task: Task {
        switch self {
        case .googleLogin(let request):
            return .requestJSONEncodable(request)
        }
    }
    
    var headers: [String : String]? { nil } // 由 HeaderPlugin 管理
}
