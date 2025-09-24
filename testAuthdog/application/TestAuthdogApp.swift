//
//  testAuthdogApp.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/22.
//

import SwiftUI
import FirebaseCore


@main
struct TestAuthdogApp: App {
    // 初始化 Firebase
   init() {
       print("init Firebase")
       FirebaseApp.configure()
   }
    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}
