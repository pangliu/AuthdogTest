//
//  UserProfileResponse.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//
import Foundation

struct UserProfileResponse: Codable {
    let id: Int
    let sub: String
    let name: String
    let email: String
    let avatar: String
    let isActive: Int?
    let createdAt: Date?
    let updatedAt: Date?

    enum CodingKeys: String, CodingKey {
        case id, sub, name, email, avatar
        case isActive = "is_active"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
