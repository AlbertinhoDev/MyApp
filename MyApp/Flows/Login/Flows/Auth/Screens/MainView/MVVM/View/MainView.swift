// MARK: - Login Auth Main View

import SwiftUI

extension Login.Auth.Main {
    enum MainViewSpacing {
        case logo
        case newHereText
        case createAccountText
        case signUpButton
        case byCreatingText
        case alreadyHaveText
        case signInButton
        
        var value: CGFloat {
            switch self {
            case .logo: return 96
            case .newHereText: return 40
            case .createAccountText: return 22
            case .signUpButton: return 51
            case .byCreatingText: return 15
            case .alreadyHaveText: return 190
            case .signInButton: return 25
            }
        }
    }
}

extension Login.Auth.Main {
    struct MainView<VM: Login.Auth.Main.ViewModelLogic>: View {
        @ObservedObject var viewModel: VM
        let id: UUID
        private let content = Login.Auth.Content.MainPage.self
        private let padding = Login.Auth.Main.MainViewSpacing.self
        
        private var attributedText: AttributedString {
            let text = AttributedString(content.info[0])
            var terms = AttributedString(content.info[1])
            let andText = AttributedString(content.info[2])
            var privacy = AttributedString(content.info[3])
            terms.foregroundColor = .blue
            privacy.foregroundColor = .blue
                
            if viewModel.tappedTerms {
                terms.foregroundColor = .blue.opacity(0.4)
            }
            
            if viewModel.tappedPrivacy {
                privacy.foregroundColor = .blue.opacity(0.4)
            }
                
            terms.link = URL(string: "terms://tap")
            privacy.link = URL(string: "privacy://tap")
            return text + terms + andText + privacy
        }
        
        init(
            id: UUID = UUID(),
            viewModel: VM
        ) {
            self.id = id
            _viewModel = ObservedObject(wrappedValue: viewModel)
        }
        
        var body: some View {
            ZStack {
                Color.CommonColors.myAppWhiteBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ///1. Logo
                    if let image = UIImage(named: content.logo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .figmaFrame(width: 245, height: 100)
                            .figmaPadding(top: padding.logo.value)
                    }
                    
                    ///2. New Here
                    Text(content.title)
                        .foregroundStyle(Color.CommonColors.myAppOrange)
                        .figmaFont(size: 32, style: .semiBold)
                        .figmaPadding(top: padding.newHereText.value)
                        
                    ///3. Create an account
                    Text(content.subTitle1)
                        .foregroundStyle(Color.CommonColors.myAppGrey)
                        .figmaFont(size: 26, style: .regular)
                        .figmaPadding(top: padding.createAccountText.value)
                    
                    VStack(alignment: .leading) {
                        ///4. Button sign up
                        Button {
                            viewModel.signUp()
                        } label: {
                            Text(content.buttonSignUp)
                                .frame(maxWidth: .infinity)
                                .figmaFrame(height: 60)
                                .figmaFont(size: 18, style: .semiBold)
                                .foregroundStyle(Color.CommonColors.myAppWhiteBackground)
                                .background(Color.CommonColors.myAppFish)
                                .figmaCornerRadius(10)
                        }
                        
                        ///5. Terms and Privacy
                        Text(attributedText)
                            .environment(\.openURL, OpenURLAction { url in
                                if url.absoluteString == "terms://tap" {
                                    viewModel.handleTermsTap()
                                    return .handled
                                } else if url.absoluteString == "privacy://tap" {
                                    viewModel.handlePrivacyTap()
                                    return .handled
                                }
                                return .systemAction
                            })
                            .figmaFont(size: 13, style: .regular)
                            .figmaPadding(top: padding.byCreatingText.value)
                    }
                    .figmaPadding(top: padding.signUpButton.value)
                    
                    ///5. Allready have...
                    Text(content.subTitle2)
                        .foregroundStyle(Color.CommonColors.myAppGrey)
                        .figmaFont(size: 22, style: .regular)
                        .figmaPadding(top: padding.alreadyHaveText.value)
                    
                    ///6. Button sign in
                    Button {
                        viewModel.signIn()
                    } label: {
                        Text(content.buttonSignIn)
                            .foregroundStyle(Color.CommonColors.myAppGreen)
                            .figmaFont(size: 22, style: .regular)
                    }
                    .figmaPadding(top: padding.signInButton.value)
                    
                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
                .figmaPadding(horizontal: 24)
                
                ///7. ProgressView
                if viewModel.isLoading {
                    CustomProgressView()
                }
                
            }
            .autoFigmaScaled()
        }
    }
}

//MARK: - Preview
#Preview {
    Login.Auth.Main.MainView(
        viewModel: Login.Auth.Main.ViewModel(
            router: PreviewRouter(),
            flowRouter: PreviewFlowRouter(),
            authService: PreviewAuthService()
        )
    )
}

private struct PreviewRouter: Login.Auth.RoutingLogic {
    func showScreen(screen: Login.Auth.Screens) {}
}

private struct PreviewFlowRouter: Login.OutputAuthRoutingLogic {
    func goToMainFlow() {}
}

private struct PreviewAuthService: Login.Auth.Main.Auth0ServiceLogic {
    func logout() async {}
    
    func login(screenHint: String?) async -> Bool { true }
}

