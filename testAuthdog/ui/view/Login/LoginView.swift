//
//  LoginView.swift
//  testAuthdog
//
//  Created by hankliu on 2025/9/22.
//

import SwiftUI
import FirebaseCore
import GoogleSignIn
import FirebaseAuth

struct LoginView: View {
    
//    init() {
//            for family in UIFont.familyNames {
//                for name in UIFont.fontNames(forFamilyName: family) {
//                    print("font name:" + name)
//                }
//            }
//        }
    
    var body: some View {
        ZStack {
            // 背景色全黑
            Color.black
                .ignoresSafeArea()
            VStack {
                // 上方圖片靠上
                Image("bg_title")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300) // 可以調整圖片高度
                    .padding(.top, 10) // 距離螢幕上方
                Image("bg_content")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                Button(action: {
                    print("Button tapped")
                    signInWithGoogle()
                }) {
                    HStack {
                        // 左邊 icon
                        Image("ic_google_login")
                            .resizable()
                            .frame(width: 20, height: 20)

                        Spacer() // 撐開空間，讓文字跑到中間

                        // 中間文字
                        Text("Login")
                            .foregroundColor(.white)
//                            .font(.custom("RuiziTaiKong-Regular", size: 20))
                            .frame(maxWidth: .infinity, alignment: .center)
                            .fontWeight(.bold)
                        Spacer() // 再加一個保持對稱
                    }
                    .padding()
                    .background(Color.black)
                       .clipShape(Capsule()) // 圓角膠囊形狀
                       .overlay(
                        Capsule().stroke(Color.color_00ed67, lineWidth: 2) // 藍色邊框
                       )
                }
                .padding(.top, 30)
                Spacer()    // 這樣會填滿剩下的空間
            }
            .padding(.horizontal, 30)
        }
    }
    
    func signInWithGoogle() {
            guard let presentingViewController = UIApplication.shared.connectedScenes
                .compactMap({ $0 as? UIWindowScene })
                .first?.windows.first?.rootViewController else {
                    print("No root view controller")
                    return
            }

            GIDSignIn.sharedInstance.signIn(withPresenting: presentingViewController) { result, error in
                if let error = error {
                    print("Google Sign-In error: \(error.localizedDescription)")
                    return
                }

                guard let user = result?.user,
                      let idToken = user.idToken?.tokenString else { return }
                
                print("Google Sign-In: \(idToken)")

//                let credential = GoogleAuthProvider.credential(withIDToken: idToken,
//                                                               accessToken: user.accessToken.tokenString)
//
//                Auth.auth().signIn(with: credential) { authResult, error in
//                    if let error = error {
//                        print("Firebase sign-in error: \(error.localizedDescription)")
//                    } else {
//                        print("User signed in: \(authResult?.user.email ?? "")")
//                    }
//                }
            }
        }
}

#Preview {
    LoginView()
}
