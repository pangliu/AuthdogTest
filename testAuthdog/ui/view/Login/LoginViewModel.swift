//
//  LoginViewModel.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/30.
//

import Foundation
import SwiftUI
import FirebaseCore
import GoogleSignIn
import FirebaseAuth

@MainActor
class LoginViewModel: ObservableObject {
    private let authRepository: AuthRepository?  // 改成 optional
    
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var user: GoogleSsoResponse? = nil
    
    // 可選 AuthRepository，方便 Preview
    init(authRepository: AuthRepository? = nil) {
        if let repo = authRepository {
            self.authRepository = repo
        } else {
            self.authRepository = nil // Preview 時可以為 nil
        }
    }
    
    
    func signInWithGoogle(presentingViewController: UIViewController) async {
        isLoading = true
        errorMessage = nil
        
        do {
            // 取得 idToken
            let idToken = try await getGoogleIdToken(presentingViewController: presentingViewController)
            print("LoginViewModel idToken: \(idToken)")
            // 取得 FCM token 或傳空字串
            let fcmToken = "f0DVvVhcT1OqnG3naN2vke:APA91bEVq7zfBQX6kwMJRTquI32NGJoLXkswf-dimMDlVKx0SsMj-XF--2AhOJNlFvua_HITfETI57kAX4WxLrBipqjCScIyGp7ATF7v944aJJQPCnS2KS4"
            
            // 呼叫後台 login API
            try await loginWithGoogle(idToken: idToken, fcmToken: fcmToken)
            
        } catch {
            self.errorMessage = error.localizedDescription
            print("Google Sign-In or API error: \(error)")
        }
        
        isLoading = false
    }
    
    // 取得 Google idToken
    private func getGoogleIdToken(presentingViewController: UIViewController) async throws -> String {
        try await withCheckedThrowingContinuation { continuation in
            GIDSignIn.sharedInstance.signIn(withPresenting: presentingViewController) { result, error in
                if let error = error {
                    continuation.resume(throwing: error)
                } else if let user = result?.user,
                          let token = user.idToken?.tokenString {
                    continuation.resume(returning: token)
                } else {
                    continuation.resume(throwing: NSError(
                        domain: "GoogleSignIn",
                        code: -1,
                        userInfo: [NSLocalizedDescriptionKey: "No idToken"]
                    ))
                }
            }
        }
    }
    
//    func loginWithGoogle(idToken: String, fcmToken: String) async {
//        
//        guard let authRepository = authRepository else {
//            print("AuthRepository is nil")
//            return
//        }
//        isLoading = true
//        errorMessage = nil
//        
//        let request = GoogleSsoRequest(idToken: idToken, fcmToken: fcmToken)
//        
//        do {
//            let response = try await authRepository.loginWithGoogle(request: request)
//            self.user = response
//            print("Login success: \(response)")
//        } catch {
//            self.errorMessage = error.localizedDescription
//            print("Login failed: \(error)")
//        }
//        
//        isLoading = false
//    }
    
    private func loginWithGoogle(idToken: String, fcmToken: String) async throws {
        guard let authRepository = authRepository else {
            print("AuthRepository is nil")
            return
        }
        let request = GoogleSsoRequest(idToken: idToken, fcmToken: fcmToken)
        print("request: \(request)")
        let response = try await authRepository.loginWithGoogle(request: request)
        self.user = response
        print("Login success: \(response)")
    }
}
