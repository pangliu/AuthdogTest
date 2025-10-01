//
//  HeaderPlugin.swift
//  testAuthdog
//
//  Created by hank Liu on 2025/9/26.
//
import Foundation
import Moya

class HeaderPlugin: PluginType {
    let headerProvider: HeaderProvider
    let headerType: HeaderType
    
    init(headerProvider: HeaderProvider, headerType: HeaderType) {
        self.headerProvider = headerProvider
        self.headerType = headerType
    }
    
    func prepare(_ request: URLRequest, target: TargetType) -> URLRequest {
        var request = request
        let headers = headerProvider.headers(for: headerType)
        print("🔹 Request Headers for \(target):", headers)
        headers.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        return request
    }
}
