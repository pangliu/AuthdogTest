//
//  Color.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/22.
//
import SwiftUI

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
    
    static let transparent  = Color(hex: 0x000000, alpha: 0.0)
    static let color_3b3838 = Color(hex: 0x3B3838)
    static let color_f5f5f5 = Color(hex: 0xF5F5F5)
    static let color_df4a3b = Color(hex: 0xDF4A3B)
    static let color_00ed67 = Color(hex: 0x00ED67)
    static let color_c4e8e7 = Color(hex: 0xC4E8E7)
    static let color_232a26 = Color(hex: 0x232A26)
    static let color_313133 = Color(hex: 0x313133)
    static let color_1c4b30 = Color(hex: 0x1C4B30)
    static let color_00e363 = Color(hex: 0x00E363)
    static let color_777575 = Color(hex: 0x777575)
}
