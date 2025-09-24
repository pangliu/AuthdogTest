//
//  GoogleSsoResponse.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//
import Foundation

struct GoogleSsoResponse: Codable {
    let accessToken: String
    let refreshToken: String
    let expireAt: String
    let user: UserProfileResponse

    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
        case expireAt = "expire_at"
        case user
    }
}
