import Flow
import SwiftUI

extension FirstProfile.CreateProfile.BaseInfo {
    struct InterestsPage<VM: FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModelLogic>: View, Identifiable {
        let id = UUID()
        @ObservedObject var viewModel: VM
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.LookingForPage.self
        
        init(
            viewModel: VM,
        ){
            _viewModel = ObservedObject(wrappedValue: viewModel)
        }
        
        var body: some View {
            let buttonLabels = content.labels
            
            VStack(spacing: 0) {
                Text(content.title)
                    .foregroundStyle(Color.CommonColors.myAppOrange)
                    .figmaFont(size: 28, style: .semiBold)
                
                Text(content.subTitle)
                    .foregroundStyle(Color.CommonColors.myAppGreen)
                    .figmaFont(size: 12, style: .regular)
                    .figmaPadding(top: 10)
                    .frame(maxWidth: .infinity)
                    .multilineTextAlignment(.center)
                
                HFlow(spacing: 13) {
                    ForEach(buttonLabels, id: \.self) { label in
                        Button {
                            viewModel.chooseStatuses(label: label)
                        } label: {
                            Text(label)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .figmaFont(size: 12, style: .regular)
                                .foregroundStyle(Color.CommonColors.myAppGrey)
                                .figmaFrame(height: 40)
                                .figmaPadding(horizontal: 18)
                                .background(
                                    Rectangle()
                                        .figmaCornerRadius(20)
                                        .foregroundStyle(viewModel.statuses.contains(label) ? Color.FirstProfileColors.lookingForActive : Color.FirstProfileColors.lookingFor)
                                    )
                            }
                        .figmaPadding(top: 4)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .figmaPadding(top: 40)
            }
        }
    }
}

#Preview {
    FirstProfile.CreateProfile.BaseInfo.InterestsPage(viewModel: FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModel())
}
