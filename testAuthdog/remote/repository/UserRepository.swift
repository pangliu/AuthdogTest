//
//  UserRepository.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//

import Moya

class UserRepository {
    private let provider: MoyaProvider<UserApi>
    
    init(headerProvider: HeaderProvider) {
        provider = MoyaProvider<UserApi>(plugins: [
            HeaderPlugin(headerProvider: headerProvider, headerType: .auth)
        ])
    }
    
    func getProfile() async throws -> UserProfileResponse {
        let response = try await provider.requestAsync(UserApi.getProfile)
        return try response.map(UserProfileResponse.self)
    }
}
