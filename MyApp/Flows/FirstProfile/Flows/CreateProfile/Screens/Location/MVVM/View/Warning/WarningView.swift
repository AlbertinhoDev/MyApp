import SwiftUI

extension FirstProfile.CreateProfile.Location {
    struct WarningView: View {
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.LocationPage.self
        private let viewModel: FirstProfile.CreateProfile.Location.LocationViewModelLogic
        
        private let baseSpacing: [CGFloat] = [
            76,
            34,
            35,
            32,
        ]
        
        init(
            viewModel: FirstProfile.CreateProfile.Location.LocationViewModelLogic
        ) {
            self.viewModel = viewModel
        }
        
        var body: some View {
            ZStack {
                Color.CommonColors.myAppWhiteBackground.ignoresSafeArea()
                
                VStack {
                    ///1. Logo
                    if let image = UIImage(named: content.logo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .figmaFrame(width: 250, height: 46)
                            .figmaPadding(top: baseSpacing[0])
                    }
                    
                    ///2. Back button
                    BackButtonView(
                        scaleSize: 1,
                        isVisible: true,
                        action: {
                            viewModel.previousView()
                        }
                    )
                    .figmaPadding(top: baseSpacing[1])
                    
                    ///3. "Sorry, you can't..."
                    Text(content.error)
                        .foregroundStyle(Color.CommonColors.myAppOrange)
                        .multilineTextAlignment(.center)
                        .figmaFont(size: 18, style: .semiBold)
                        .figmaPadding(top: baseSpacing[2])
                    
                    ///4. Image
                    if let image = UIImage(named: content.cantProcced) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .figmaFrame(width: 330, height: 290)
                            .figmaPadding(top: baseSpacing[3])
                    }
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    let router = Navigation.Router()
    
    FirstProfile.CreateProfile.Location.WarningView(viewModel: FirstProfile.CreateProfile.Location.LocationViewModel(router: FirstProfile.CreateProfile.Flow(coordinator: nil, router: router, startScreen: .baseInfo)))
}
