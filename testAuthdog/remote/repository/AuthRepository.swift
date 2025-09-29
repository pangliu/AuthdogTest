//
//  AuthRepository.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//

import Moya

class AuthRepository {
    private let provider: MoyaProvider<AuthApi>
    
    init(headerProvider: HeaderProvider) {
        // 使用 HeaderPlugin，根據不同 API 自動加 device / auth / none header
        provider = MoyaProvider<AuthApi>(plugins: [
            HeaderPlugin(headerProvider: headerProvider, headerType: .device) // device header
        ])
    }
    
    func loginWithGoogle(request: GoogleSsoRequest) async throws -> GoogleSsoResponse {
        let response = try await provider.requestAsync(AuthApi.googleLogin(request: request))
        return try response.map(GoogleSsoResponse.self)
    }
}
