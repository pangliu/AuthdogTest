//
//  PlatformRepository.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//
import Moya

class PlatformRepository {
    private let provider: MoyaProvider<PlatformApi>
    
    init(headerProvider: HeaderProvider) {
        provider = MoyaProvider<PlatformApi>(plugins: [
            HeaderPlugin(headerProvider: headerProvider, headerType: .none)
        ])
    }
    
    func getPlatformList() async throws -> [PlatformInfoResponse] {
        let response = try await provider.requestAsync(PlatformApi.getPlatformList)
        return try response.map([PlatformInfoResponse].self)
    }
}
