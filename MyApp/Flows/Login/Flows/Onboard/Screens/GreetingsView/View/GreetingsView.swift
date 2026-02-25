//MARK: - Greetings View

import SwiftUI

extension Login.Onboard.Greetings {
    enum GreetingsViewSpacing {
        case logo
        case text
        case button
        
        var value: CGFloat {
            switch self {
            case .logo: return 148
            case .text: return 50
            case .button: return 97
            }
        }
    }
}

extension Login.Onboard.Greetings {
    struct GreetingsView: View {
        private var viewModel: Login.Onboard.Greetings.ViewModelLogic
        private let id: UUID
        private let content = Login.Onboard.Content.GreetingsPage.self
        private let padding = Login.Onboard.Greetings.GreetingsViewSpacing.self
        
        init(
            id: UUID = UUID(),
            viewModel: Login.Onboard.Greetings.ViewModelLogic
        ) {
            self.id = id
            self.viewModel = viewModel
        }
        
        var body: some View {
            ZStack {
                Color(.white)
                    .ignoresSafeArea()
                
                VStack {
                    if let image = UIImage(named: content.logo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .figmaFrame(width: 318, height: 150)
                            .figmaPadding(top: padding.logo.value)
                    }
                    
                    ///2. "Hello dear!
                    Text(content.title)
                        .figmaFont(size: 34, style: .regular)
                        .multilineTextAlignment(.center)
                        .figmaPadding(top: padding.text.value)
                        .figmaPadding(horizontal: 4)
                    
                    ///3. Button
                    Button {
                        viewModel.nextScreen(screen: Login.Onboard.Screens.description)
                    } label: {
                        Text(content.buttonTitle)
                            .figmaFrame(width: 260, height: 60)
                            .figmaFont(size: 18, style: .semiBold)
                            .foregroundStyle(.white)
                            .background(Color.CommonColors.myAppFish)
                            .cornerRadius(10)
                    }
                    .figmaPadding(top: padding.button.value)
                    
                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
            }
            .autoFigmaScaled()
        }
    }
}

//MARK: - Preview
#Preview {
    struct PreviewViewModel: Login.Onboard.Greetings.ViewModelLogic {
        func previousView() {}
        
        func nextScreen(screen: Login.Onboard.Screens) {}
    }
    return Login.Onboard.Greetings.GreetingsView(viewModel: PreviewViewModel())
}
