//
//  ServiceResponse.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//
import Foundation

// Generic Response wrapper
struct ServiceResponse<T: Codable>: Codable {
    let data: T?
    let message: String?
    let code: Int?
}
