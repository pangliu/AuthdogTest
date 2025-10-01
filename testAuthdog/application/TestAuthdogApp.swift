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
            // 建立 HeaderProvider
//            let headerProvider = DefaultHeaderProvider()
            // 建立 Repository
//            let authRepository = AuthRepository(headerProvider: headerProvider)
            // 建立 ViewModel
//            let viewModel = LoginViewModel(authRepository: authRepository)
//            LoginView(viewModel: <#T##LoginViewModel#>)
            LoginView()
        }
    }
}
