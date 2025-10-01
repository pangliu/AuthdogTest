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

    @StateObject private var viewModel: LoginViewModel
    
    @MainActor
    init(viewModel: LoginViewModel? = nil) {
        let headerProvider = DefaultHeaderProvider()
        let repo = AuthRepository(headerProvider: headerProvider)
        _viewModel = StateObject(wrappedValue: viewModel ?? LoginViewModel(authRepository: repo))
    }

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
                            .padding(.leading, 20)

                        // 中間文字
                        Text("Google Login")
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                            .font(.system(size: 20))
                            .padding(.trailing, 20)
                    }
                    .padding(.vertical, 10)
                    .background(Color.black)
                       .clipShape(Capsule()) // 圓角膠囊形狀
                       .overlay(
                        Capsule().stroke(Color.color_00ed67, lineWidth: 2)
                       )
                }
                .padding(.top, 20)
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

//        GIDSignIn.sharedInstance.signIn(withPresenting: presentingViewController) { result, error in
//            if let error = error {
//                print("Google Sign-In error: \(error.localizedDescription)")
//                return
//            }
//
//            guard let user = result?.user,
//                  let idToken = user.idToken?.tokenString else { return }
//            
//            print("Google Sign-In: \(idToken)")
//        }
        
        // async 呼叫 viewModel
        Task {
            await viewModel.signInWithGoogle(presentingViewController: presentingViewController)
        }
    }
}

//#Preview {
//    let headerProvider = DefaultHeaderProvider()
//    let fakeAuthRepository = AuthRepository(headerProvider: headerProvider)
//    let viewModel = LoginViewModel(authRepository: fakeAuthRepository)
//    
//    LoginView(viewModel: viewModel)
//}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        let headerProvider = DefaultHeaderProvider()
        let fakeAuthRepository = AuthRepository(headerProvider: headerProvider)
        let viewModel = LoginViewModel(authRepository: fakeAuthRepository)
        
        return LoginView(viewModel: viewModel)
    }
}
