import SwiftUI

extension FirstProfile.CreateProfile.Location {
    struct RepeatGeolocationRequestView: View {
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.LocationPage.self
        private let viewModel: FirstProfile.CreateProfile.Location.LocationViewModelLogic
        
        private let baseSpacing: [CGFloat] = [
            130,
            32,
            52,
            27,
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
                        isVisible: false,
                        action: { }
                    )
                    .figmaPadding(top: baseSpacing[1])
                    
                    ///3.
                    Text(content.description)
                        .foregroundStyle(Color.CommonColors.myAppOrange)
                        .multilineTextAlignment(.center)
                        .figmaFont(size: 18, style: .semiBold)
                        .figmaPadding(top: baseSpacing[2])
                    
                    ///4.
                    VStack(spacing: 0) {
                        VStack {
                            Text(content.request)
                                .figmaFont(size: 18, style: .regular)
                                .foregroundStyle(Color.FirstProfileColors.greyActive)
                                .multilineTextAlignment(.center)
                                .figmaFrame(height: 115)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .clipped()
                        }
                        
                        Divider()
                            
                        VStack(spacing: 0) {
                            ///"Allow"
                            Button {
                                viewModel.openLocationSettings()
                            } label: {
                                Text(content.allow)
                                    .foregroundStyle(Color.FirstProfileColors.greyActive)
                                    .figmaFont(size: 18, style: .regular)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                            }
                                    
                            Divider()
                                
                            ///"Don't allow"
                            Button {
                                viewModel.dontAllow()
                            } label: {
                                Text(content.dontAllow)
                                    .foregroundStyle(Color.FirstProfileColors.greyActive)
                                    .figmaFont(size: 18, style: .regular)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                            }
                            
                        }
                        .figmaFrame(height: 110)
                    }
                    .figmaFrame(width: 350, height: 225)
                    .overlay {
                        FigmaRoundedRectangleStroke(radius: 20, lineWidth: 1, color: Color.FirstProfileColors.lookingFor)
                    }
                    .figmaPadding(top: baseSpacing[3])

                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
            }
            .autoFigmaScaled()
        }
    }
}

#Preview {
    let router = Navigation.Router()
    
    FirstProfile.CreateProfile.Location.RepeatGeolocationRequestView(viewModel: FirstProfile.CreateProfile.Location.LocationViewModel(router: FirstProfile.CreateProfile.Flow(coordinator: nil, router: router, startScreen: .baseInfo)))
}
