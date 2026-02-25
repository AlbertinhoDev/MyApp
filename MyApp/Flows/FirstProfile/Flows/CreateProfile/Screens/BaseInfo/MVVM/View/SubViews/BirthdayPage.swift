import Combine
import SwiftUI

extension FirstProfile.CreateProfile.BaseInfo {
    struct BirthdayPage<VM: FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModelLogic>: View, Identifiable {
        @ObservedObject var viewModel: VM
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.BirthdayPage.self
        @State var showPicker: Bool = false
        private var padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.Type
        let id = UUID()
        
        private var minimumDate: Date {
            Calendar.current.date(byAdding: .year, value: -100, to: Date()) ?? Date()
        }
        
        init (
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
                
                ///3. Date picker for date of birth
                HStack {
                    Rectangle()
                        .figmaFrame(height: 60)
                        .figmaPadding(horizontal: 0)
                        .opacity(0)
                    
                    Button {
                        showPicker.toggle()
                    } label: {
                        Text(viewModel.birthday.formatted(date: .abbreviated, time: .omitted))
                            .figmaFont(size: 16, style: .medium)
                    }
                    .foregroundStyle(Color.CommonColors.myAppGrey)
                    .sheet(isPresented: $showPicker) {
                        VStack {
                            Text(content.subTitle)
                                .foregroundStyle(Color.CommonColors.myAppGrey)
                            
                            DatePicker(
                                "",
                                selection: $viewModel.birthday,
                                in: minimumDate...Date(),
                                displayedComponents: .date
                            )
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .figmaPadding(top: 40)
                            
                            Button {
                                showPicker.toggle()
                            } label: {
                                Text("Apply")
                                    .figmaFont(size: 16, style: .medium)
                            }
                            .figmaPadding(vertical: 16)
                            .figmaPadding(horizontal: 16)
                            .foregroundStyle(Color.CommonColors.myAppWhiteBackground)
                            .background(Color.CommonColors.myAppFish)
                            .figmaCornerRadius(10)
                            .figmaPadding(top: 40)
                        }
                    }
                    .figmaFrame(width: 221, height: 60)
                    .background(Color.CommonColors.myAppPinkBackground)
                    .figmaCornerRadius(10)
                    .figmaPadding(top: padding.underSubtitleContent.value)
                    
                    Rectangle()
                        .figmaFrame(height: 60)
                        .figmaPadding(horizontal: 0)
                        .opacity(0)
                }
                
                ///4. Hints
                Text(viewModel.hints)
                    .foregroundStyle(Color.CommonColors.myAppGreen)
                    .figmaFont(size: 12, style: .regular)
                    .figmaPadding(top: padding.infoText.value)
            }
        }
    }
}

// MARK: - Preview
#Preview {
    FirstProfile.CreateProfile.BaseInfo.BirthdayPage(
        viewModel: FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModel(),
        padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.self
    )
}

