//
//  DeviceInfo.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/24.
//

import Foundation
import UIKit

struct DeviceData {
    static var deviceId: String {
        UIDevice.current.identifierForVendor?.uuidString ?? "unknown-device-id"
    }
    
    static var deviceName: String {
        UIDevice.current.name
    }
    
    static var osType: String {
        "iOS"
    }
    
    static var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    
    static var locale: String {
        Locale.current.identifier
    }
}
