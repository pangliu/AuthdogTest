//
//  GoogleSsoRequest.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//
import Foundation

struct GoogleSsoRequest: Codable {
    let idToken: String
    let fcmToken: String?

    enum CodingKeys: String, CodingKey {
        case idToken = "id_token"
        case fcmToken = "fcm_token"
    }
}
