//
//  PlatformInfoResponse.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//
import Foundation

struct PlatformInfoResponse: Codable {
    let id: Int
    let name: String
    let logo: String?
    let link: String?
}
