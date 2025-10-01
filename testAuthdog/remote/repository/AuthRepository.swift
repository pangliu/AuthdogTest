//
//  AuthRepository.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//

import Moya
import Foundation

class AuthRepository {
    private let provider: MoyaProvider<AuthApi>
    
    init(headerProvider: HeaderProvider) {
        // 使用 HeaderPlugin，根據不同 API 自動加 device / auth / none header
        provider = MoyaProvider<AuthApi>(plugins: [
            HeaderPlugin(headerProvider: headerProvider, headerType: .device),// device header
            NetworkLoggerPlugin()  // 加上 Logging
        ])
    }
    
//    func loginWithGoogle(request: GoogleSsoRequest) async throws -> GoogleSsoResponse {
//        let response = try await provider.requestAsync(AuthApi.googleLogin(request: request))
//        // 先解析成通用回應
//        let apiResponse = try response.map(ApiResponse<GoogleSsoResponse>.self)
//        return apiResponse.data
//    }
    func loginWithGoogle(request: GoogleSsoRequest) async throws -> GoogleSsoResponse {
        return try await withCheckedThrowingContinuation { continuation in
            provider.request(AuthApi.googleLogin(request: request)) { result in
                switch result {
                case .success(let response):
                    do {
//                        if let json = String(data: response.data, encoding: .utf8) {
//                            print("🔵 API Response JSON:", json)
//                        }
                        let decoded = try JSONDecoder().decode(GoogleSsoResponse.self, from: response.data)
                        continuation.resume(returning: decoded)
                    } catch {
                        continuation.resume(throwing: error)
                    }

                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
   
}
