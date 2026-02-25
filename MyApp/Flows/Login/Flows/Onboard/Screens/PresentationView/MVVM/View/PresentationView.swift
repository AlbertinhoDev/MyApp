//MARK: - Presentation View

import SwiftUI
import Combine

extension Login.Onboard.Presentation {
    enum PresentationViewSpacing {
        case logo
        case backButton
        case image
        case text
        case pageControl
        
        var value: CGFloat {
            switch self {
            case .logo: return 100
            case .backButton: return 24
            case .image: return 51
            case .text: return 51
            case .pageControl: return 74
            }
        }
    }
}

extension Login.Onboard.Presentation {
    struct PresentationView<VM: Login.Onboard.Presentation.ViewModelLogic>: View {
        @ObservedObject var viewModel: VM
        let id: UUID
        private let content = Login.Onboard.Content.PresentationPage.self
        private let padding = Login.Onboard.Presentation.PresentationViewSpacing.self
        
        init(
            id: UUID = UUID(),
            viewModel: VM
        ) {
            self.id = id
            _viewModel = ObservedObject(wrappedValue: viewModel)
        }
        
        var body: some View {
            ZStack {
                Color.CommonColors.myAppPinkBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ///1. Logo
                    if let image = UIImage(named: content.logo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .figmaFrame(width: 318, height: 150)
                            .figmaPadding(top: padding.logo.value)
                    }
                    
                    ///2. BackButton
                    BackButtonView(
                        isVisible: viewModel.currentPage > 0,
                        action: viewModel.previousPage
                    )
                    .figmaPadding(top: padding.backButton.value)
                    
                    ///3. Image + Text
                    TabView(selection: $viewModel.currentPage) {
                        ForEach(0..<viewModel.pages.count, id: \.self) { index in
                            let page = viewModel.pages[index]
                            
                            VStack(spacing: 0) {
                                if let image = UIImage(named: page.image) {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFit()
                                        .figmaFrame(width: 273, height: 230)
                                        .figmaPadding(top: padding.image.value)
                                        .clipped()
                                }
                                
                                Spacer()
                                
                                Text(page.text)
                                    .figmaFont(size: 20, style: .medium)
                                    .multilineTextAlignment(.center)
                                    .figmaPadding(bottom: padding.text.value)
                            }
                            .tag(index)
                        }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                    
                    ///4. Buttons
                    HStack {
                        Button {
                            viewModel.skip()
                        } label: {
                            Text(content.buttonSkip)
                                .font(.headline)
                                .foregroundStyle(Color.OnboardingColors.myAppButton)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 0) {
                            ForEach(0..<viewModel.pages.count, id: \.self) { index in
                                Rectangle()
                                    .figmaCornerRadius(4)
                                    .foregroundStyle(viewModel.currentPage == index ? Color.CommonColors.myAppOrange : Color.CommonColors.myAppGreen)
                                    .figmaFrame(width: 32, height: 4)
                                    .figmaPadding(horizontal: 4)
                                    .animation(.easeInOut(duration: 0.3), value: viewModel.currentPage)
                            }
                        }
                        .figmaFrame(width: 202, height: 4)
                        
                        Spacer()
                        
                        Button {
                            viewModel.nextPage()
                        } label: {
                            Text(content.buttonNext)
                                .font(.headline)
                                .foregroundStyle(.black)
                        }
                    }
                    .figmaPadding(bottom: padding.pageControl.value)
                    
                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
                .figmaPadding(horizontal: 26)
            }
            .autoFigmaScaled()
            .onAppear { UIScrollView.appearance().isScrollEnabled = false }
            .onDisappear { UIScrollView.appearance().isScrollEnabled = true }
        }
    }
}

//MARK: - Preview
#Preview("PresentationView") {
    final class MockViewModel: ObservableObject, Login.Onboard.Presentation.ViewModelLogic {
        @Published var currentPage: Int = 1
        
        var pages: [(image: String, text: String)] = [
            (image: Login.Onboard.Content.PresentationPage.images[0], text: Login.Onboard.Content.PresentationPage.titles[0]),
            (image: Login.Onboard.Content.PresentationPage.images[1], text: Login.Onboard.Content.PresentationPage.titles[1]),
            (image: Login.Onboard.Content.PresentationPage.images[2], text: Login.Onboard.Content.PresentationPage.titles[2]),
            (image: Login.Onboard.Content.PresentationPage.images[3], text: Login.Onboard.Content.PresentationPage.titles[3]),
            (image: Login.Onboard.Content.PresentationPage.images[4], text: Login.Onboard.Content.PresentationPage.titles[4])
        ]

        func nextPage() {
            if currentPage < pages.count - 1 {
                currentPage += 1
            }
        }
        
        func previousPage() {
            if currentPage > 0 {
                currentPage -= 1
            }
        }
        
        func skip() {
            currentPage = pages.count - 1
        }
    }

    return Login.Onboard.Presentation.PresentationView(viewModel: MockViewModel())
}

