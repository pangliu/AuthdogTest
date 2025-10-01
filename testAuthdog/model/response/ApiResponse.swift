//
//  ApiResponse.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/30.
//

struct ApiResponse<T: Codable>: Codable {
    let code: Int
    let message: String
    let data: T
}
