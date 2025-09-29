//
//  HeaderProvider.swift
//  testAuthdog
//
//  Created by hank Liu on 2025/9/26.
//

protocol HeaderProvider {
    var accessToken: String? { get set }
    func headers(for type: HeaderType) -> [String: String]
}

enum HeaderType {
    case device
    case auth
    case none
}

class DefaultHeaderProvider: HeaderProvider {
    var accessToken: String? // 登入後設定
    
    func headers(for type: HeaderType) -> [String: String] {
        switch type {
        case .device:
            return [
                "X-Device-ID": DeviceData.deviceId,
                "X-Device-Name": DeviceData.deviceName,
                "X-OS-Type": DeviceData.osType,
                "X-App-Version": DeviceData.appVersion,
                "X-Locale": DeviceData.locale
            ]
        case .auth:
            if let token = accessToken {
                return ["Authorization": "Bearer \(token)"]
            }
            return [:]
        case .none:
            return [:]
        }
    }
}
