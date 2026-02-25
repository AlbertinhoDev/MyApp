import SwiftUI
import Combine

extension FirstProfile.CreateProfile.BaseInfo {
    struct NamePage<VM: FirstProfile.CreateProfile.BaseInfo.NamePageViewModelLogic>: View, Identifiable {
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.NamePage.self
        @ObservedObject var viewModel: VM
        @State private var padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.Type
        let id = UUID()
        @Binding var isKeyboardVisible: Bool
        
        private var spacingScale: CGFloat {
            isKeyboardVisible ? 0.4 : 1.0
        }
        
        init(
            viewModel: VM,
            padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.Type,
            isKeyboardVisible: Binding<Bool>
        ) {
            _viewModel = ObservedObject(wrappedValue: viewModel)
            self.padding = padding
            self._isKeyboardVisible = isKeyboardVisible
        }
        
        var body: some View {
            VStack(spacing: 0) {
                VStack(spacing: 0) {
                    ///1. Title
                    Text(content.title)
                        .foregroundStyle(Color.CommonColors.myAppOrange)
                        .figmaFont(size: 28, style: .semiBold)
                    
                    ///2. Subtitle 
                    Text(content.subTitle)
                        .foregroundStyle(Color.CommonColors.myAppGrey)
                        .figmaFont(size: 18, style: .medium)
                        .figmaPadding(top: padding.subtitle.value * spacingScale)
                }
                .onTapGesture {
                    UIApplication.shared.endEditing()
                }
                
                ///3. Text field for name
                HStack(spacing: 0) {
                    Rectangle()
                        .figmaFrame(height: 60)
                        .opacity(0)
                        .onTapGesture {
                            UIApplication.shared.endEditing()
                        }
                    
                    TextField("", text: $viewModel.fullName, prompt: Text(verbatim: ""))
                        .figmaPadding(horizontal: 16)
                        .figmaFont(size: 18, style: .regular)
                        .foregroundStyle(Color.CommonColors.myAppGrey)
                        .figmaFrame(width: 350, height: 60)
                        .background(content: {
                            Rectangle()
                                .foregroundStyle(Color.CommonColors.myAppPinkBackground)
                                .figmaCornerRadius(10)
                        })
                        .submitLabel(.continue)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled(true)
                        .textContentType(.name)
                        .keyboardType(.asciiCapable)
                        .onChange(of: viewModel.fullName) { oldValue, newValue in
                            viewModel.updateHints()
                            viewModel.validateName()
                            viewModel.validateButton()
                        }
                    
                    Rectangle()
                        .figmaFrame(height: 60)
                        .opacity(0)
                        .onTapGesture {
                            UIApplication.shared.endEditing()
                        }
                }
                .figmaPadding(top: padding.underSubtitleContent.value * spacingScale)
                
                ///4. Hints
                Text(viewModel.hints)
                    .foregroundStyle(Color.CommonColors.myAppGreen)
                    .figmaFont(size: 12, style: .regular)
                    .figmaPadding(top: padding.infoText.value * spacingScale)
                    .onTapGesture {
                        UIApplication.shared.endEditing()
                    }
            }
        }
    }
}

// MARK: - Preview
#Preview {
    @Previewable @State var isKeyboardVisible = false
    @Previewable @State var isFullNameValide = false
    
    FirstProfile.CreateProfile.BaseInfo.NamePage(
        viewModel: FirstProfile.CreateProfile.BaseInfo.NamePageViewModel(),
        padding: FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.self,
        isKeyboardVisible: $isKeyboardVisible
    )
}
