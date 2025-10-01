//
//  NetworkLoggerPlugin.swift
//  testAuthdog
//
//  Created by hankliu on 2025/10/1.
//

import Moya

/// 自訂 Logging Plugin
final class NetworkLoggerPlugin: PluginType {
    
    func willSend(_ request: RequestType, target: TargetType) {
        guard let request = request.request else { return }
        
        print("🟢 [Request] \(request.httpMethod ?? "") \(request.url?.absoluteString ?? "")")
        
        // headers
        if let headers = request.allHTTPHeaderFields {
            print("Headers: \(headers)")
        }
        
        // body
        if let body = request.httpBody,
           let bodyString = String(data: body, encoding: .utf8) {
            print("Body: \(bodyString)")
        }
    }
    
    func didReceive(_ result: Result<Response, MoyaError>, target: TargetType) {
        switch result {
        case .success(let response):
            print("🔵 [Response] \(response.statusCode) \(response.response?.url?.absoluteString ?? "")")
            if let jsonString = String(data: response.data, encoding: .utf8) {
                print("Response Body: \(jsonString)")
            }
        case .failure(let error):
            print("🔴 [Error] \(error.localizedDescription)")
        }
    }
}
