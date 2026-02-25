//MARK: - Description View

import SwiftUI

extension Login.Onboard.Description {
    enum DescriptionViewSpacing {
        case thisIsText
        case logo
        case hereYouText
        case dropsAndDropsText
        case betweenDrops
        case buttons
        
        var value: CGFloat {
            switch self {
            case .thisIsText: return 120
            case .logo: return 33
            case .hereYouText: return 33
            case .dropsAndDropsText: return 20
            case .betweenDrops: return 10
            case .buttons: return 20
            }
        }
    }
}

extension Login.Onboard.Description {
    struct DescriptionView: View {
        private var viewModel: Login.Onboard.Greetings.ViewModelLogic
        let id: UUID
        private let content = Login.Onboard.Content.DescriptionPage.self
        private let padding = Login.Onboard.Description.DescriptionViewSpacing.self
        
        init(
            id: UUID = UUID(),
            viewModel: Login.Onboard.Greetings.ViewModelLogic
        ) {
            self.id = id
            self.viewModel = viewModel
        }
        
        var body: some View {
            ZStack {
                Color.CommonColors.myAppPinkBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ///1.
                    Text(content.descriptions[0])
                        .figmaFont(size: 30, style: .medium)
                        .figmaPadding(top: padding.thisIsText.value)
                    
                    ///2. Logo
                    if let image = UIImage(named: content.logo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .figmaFrame(width: 318, height: 150)
                            .figmaPadding(top: padding.logo.value)
                    }
                    
                    ///3.
                    Text(content.descriptions[1])
                        .figmaFont(size: 30, style: .medium)
                        .figmaPadding(top: padding.hereYouText.value)
                    
                    VStack(spacing: 0) {
                        HStack {
                            ///4. Drop 1
                            if let image = UIImage(named: content.drops[0]) {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFit()
                                    .figmaFrame(width: 98, height: 101)
                                    
                            }
                            
                            ///5
                            Text(content.descriptions[2])
                                .figmaFont(size: 22, style: .medium)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .figmaPadding(bottom: padding.betweenDrops.value)
                        
                        HStack {
                            ///6. Drop 2
                            if let image = UIImage(named: content.drops[1]) {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFit()
                                    .figmaPadding(leading: 30)
                                    .figmaFrame(width: 116, height: 115)
                            }
                            
                            ///7.
                            Text(content.descriptions[3])
                                .figmaFont(size: 22, style: .medium)
                        }
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .figmaPadding(bottom: padding.betweenDrops.value)
                        
                        HStack {
                            ///8. Drop 3
                            if let image = UIImage(named: content.drops[2]) {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFit()
                                    .figmaFrame(width: 120, height: 114)
                            }
                            ///9.
                            Text(content.descriptions[4])
                                .figmaFont(size: 22, style: .medium)
                                .figmaPadding(leading: -20)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .figmaPadding(top: padding.dropsAndDropsText.value)
                    
                    ///10. Buttons
                    HStack {
                        Button {
                            viewModel.previousView()
                        } label: {
                            Image(systemName: content.arrowLeft)
                                .figmaFont(size: 22, style: .medium)
                                .foregroundStyle(.black)
                        }
                        Spacer()
                        
                        Button {
                            viewModel.nextScreen(screen: Login.Onboard.Screens.presentation)
                        } label: {
                            Text(content.buttonNext)
                                .figmaFont(size: 22, style: .medium)
                                .foregroundStyle(.black)
                        }
                    }
                    .figmaPadding(top: padding.buttons.value)
                }
                .figmaPadding(horizontal: 24)
                .ignoresSafeArea(edges: .top)
            }
            .autoFigmaScaled()
        }
    }
}

//MARK: - Preview
#Preview {
    struct MockRouter: Login.Onboard.RoutingLogic {
        func previousView() {}
        func nextScreen(screen: Login.Onboard.Screens) {}
    }
    let router = MockRouter()
    let vm = Login.Onboard.Greetings.ViewModel(router: router)
    return Login.Onboard.Description.DescriptionView(viewModel: vm)
}
