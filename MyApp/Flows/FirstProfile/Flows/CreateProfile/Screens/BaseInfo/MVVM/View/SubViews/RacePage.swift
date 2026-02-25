import SwiftUI
extension FirstProfile.CreateProfile.BaseInfo {
    struct RacePage<VM: FirstProfile.CreateProfile.BaseInfo.RacePageViewModelLogic>: View, Identifiable {
        let id = UUID()
        private var padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.Type
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.RacePage.self
        @ObservedObject var viewModel: VM
        
        init(
            viewModel: VM,
            padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.Type
        ) {
            _viewModel = ObservedObject(wrappedValue: viewModel)
            self.padding = padding
        }
        
        var body: some View {
            VStack(spacing: 0) {
                ///1. Title
                Text(content.title)
                    .foregroundStyle(Color.CommonColors.myAppOrange)
                    .figmaFont(size: 28, style: .semiBold)

                ///2. Subtitle
                Text(content.subTitle)
                    .foregroundStyle(Color.CommonColors.myAppGrey)
                    .figmaFont(size: 18, style: .medium)
                    .figmaPadding(top: padding.subtitle.value)
                
                ///3. Buttons 
                HStack(spacing: 24) {
                    VStack {
                        Button {
                            viewModel.race = viewModel.race == .human ? .none : .human
                        } label: {
                            Image(viewModel.race == .human ? content.humanActiveImage : content.humanImage)
                                .resizable()
                                .scaledToFit()
                                .figmaFrame(width: 100, height: 100)
                        }
                        .buttonStyle(.plain)
                        
                        Text(content.elf)
                            .figmaFont(size: 18, style: .medium)
                            .figmaPadding(top: 16)
                    }
                    
                    VStack(spacing: 0) {
                        Button {
                            viewModel.race = viewModel.race == .elf ? .none : .elf
                        } label: {
                            Image(viewModel.race == .elf ? content.elfActiveImage : content.elfImage)
                                .resizable()
                                .scaledToFit()
                                .figmaFrame(width: 100, height: 100)
                        }
                        .buttonStyle(.plain)
                        
                        Text(content.human)
                            .figmaFont(size: 18, style: .medium)
                            .figmaPadding(top: 16)
                    }
                }
                .figmaPadding(top: padding.underSubtitleContent.value)
            }
        }
    }
}

#Preview {
    FirstProfile.CreateProfile.BaseInfo.RacePage(viewModel: FirstProfile.CreateProfile.BaseInfo.RacePageViewModel(),
        padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.self)
}
