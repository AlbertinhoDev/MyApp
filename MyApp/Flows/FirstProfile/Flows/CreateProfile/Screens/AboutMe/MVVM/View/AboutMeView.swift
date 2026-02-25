
import SwiftUI
import Combine

enum AboutMeBaseSpacing {
    case logo
    case backButton
    case lifestyle
    case list
    case aboutMe
    case textField
    case nextButton
    
    var value: CGFloat {
        switch self {
        case .logo: return 126
        case .backButton: return 32
        case .lifestyle: return 41
        case .list: return 17
        case .aboutMe: return 48
        case .textField: return 16
        case .nextButton: return 16
        }
    }
}

extension FirstProfile.CreateProfile {
    struct AboutMeView<
        ViewModel: FirstProfile.CreateProfile.AboutMeViewModelLogic
    >: View {
        private let content = FirstProfile.CreateProfile.Content.AboutMe.self
        @ObservedObject private var viewModel: ViewModel
        private let padding = AboutMeBaseSpacing.self
        
        init(
            viewModel: ViewModel
        ) {
            _viewModel = ObservedObject(wrappedValue: viewModel)
        }
        
        var body: some View {
            ZStack {
                Color.CommonColors.myAppWhiteBackground
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ///1. Logo
                    if let image = UIImage(named: content.logo) {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .figmaFrame(width: 250, height: 46)
                            .figmaPadding(top: padding.logo.value)
                    }
                    
                    ///2. Back Button
                    BackButtonView(
                        scaleSize: 1,
                        isVisible: true,
                        action: {
                            viewModel.goToPreviousBaseInfoView()
                        }
                    )
                    .figmaPadding(top: padding.backButton.value)
                    
                    VStack {
                        ///3. Text "Lifestyle"
                        Text(content.lifestyle)
                            .figmaFont(size: 18, style: .semiBold)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .background {
                                FigmaRoundedRectangleFill(radius: 20, style: .circular, color: Color.FirstProfileColors.lookingForActive)
                                    .figmaFrame(height: 42)
                                
                            }
                            .figmaPadding(top: padding.lifestyle.value)
                        
                        ///4. List
                        ScrollView {
                            FigmaVStack(alignment: .leading, spacing: 14) {
                                ForEach ($viewModel.items) { $item in
                                    ExpandableOptionRow(
                                        title: item.title,
                                        options: item.options,
                                        selection: $item.selected
                                    )
                                }
                            }
                            .figmaPadding(trailing: 10)
                            
                            ///5. Text "About Me"
                            Text(content.aboutMe)
                                .figmaFont(size: 18, style: .semiBold)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .background {
                                    FigmaRoundedRectangleFill(radius: 20, style: .circular, color: Color.FirstProfileColors.lookingForActive)
                                        .figmaFrame(height: 42)
                                }
                                .figmaPadding(top: padding.aboutMe.value)
                            
                            TextField("", text: $viewModel.addAboutMe, prompt: Text(verbatim: "???"))
                                .figmaFrame(height: 163)
                                .figmaPadding(top: padding.textField.value)
                            
                            
                        }
                        .figmaPadding(top: padding.list.value)
                        
                        ///7. Button Next
                        Button {
                            
                        } label: {
                            Text(content.nextButton)
                                .figmaFont(size: 18, style: .semiBold)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .foregroundStyle(Color.CommonColors.myAppWhiteBackground)
                                .figmaFrame(height: 60)
                                .background {
                                    FigmaRoundedRectangleFill(radius: 10, color: Color.CommonColors.myAppFish)
                                }
                        }
                        .figmaPadding(bottom: padding.nextButton.value)
                    }
                    .figmaFrame(width: 350)
                }
                .ignoresSafeArea(edges: .top)
            }
            .autoFigmaScaled()
        }
    }
}

struct ExpandableOptionRow: View {
    let title: String
    let options: [String]
    @Binding var selection: [String]
    @State private var isExpanded = false
    let columns = [GridItem(.adaptive(minimum: 90), spacing: 0)]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Button {
                withAnimation { isExpanded.toggle() }
            } label: {
                HStack {
                    Text(title)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .rotationEffect(.degrees(isExpanded ? 90 : 0))
                }
            }
            .buttonStyle(.plain)

            if isExpanded {
                LazyVGrid(columns: columns, alignment: .leading, spacing: 10) {
                    ForEach(options, id: \.self) { option in
                        let isSelected = selection.contains(option)
                        Text(option)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                Capsule().fill(isSelected ? Color.orange.opacity(0.2) : Color.gray.opacity(0.15))
                            )
                            .onTapGesture {
                                if isSelected {
                                    selection.removeAll { $0 == option }
                                } else {
                                    selection.append(option)
                                }
                            }
                    }
                }
            }
        }
    }
}

#Preview {
    let router = FirstProfile.CreateProfile.Flow(
        coordinator: nil,
        router: Navigation.Router(),
        startScreen: .aboutMe
    )
    let viewModel = FirstProfile.CreateProfile.AboutMeViewModel(router: router)
    FirstProfile.CreateProfile.AboutMeView(viewModel: viewModel)
}
