import Combine
import SwiftUI

extension FirstProfile.CreateProfile.BaseInfo {
    enum BaseInfoSpacing {
        case logo
        case backButton
        case dynamicView
        case subtitle
        case underSubtitleContent
        case infoText
        case nextButton
        case pageControl
        
        var value: CGFloat {
            switch self {
            case .logo: return 80
            case .backButton: return 20
            case .dynamicView: return 20
            case .subtitle: return 58
            case .underSubtitleContent: return 51
            case .infoText: return 10
            case .nextButton: return 65
            case .pageControl: return 56
            }
        }
    }
}

extension FirstProfile.CreateProfile.BaseInfo {
    struct BaseInfoView<
        NamePageVM: FirstProfile.CreateProfile.BaseInfo.NamePageViewModelLogic,
        BirthdayPageVM: FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModelLogic,
        RacePageVM: FirstProfile.CreateProfile.BaseInfo.RacePageViewModelLogic,
        InterestsPageVM: FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModelLogic,
        ViewModel: FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModelLogic
    >: View {
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.self
        private let padding = FirstProfile.CreateProfile.BaseInfo.BaseInfoSpacing.self
        @ObservedObject private var viewModel: ViewModel
        @ObservedObject private var namePageVM: NamePageVM
        @ObservedObject private var birthdayPageVM: BirthdayPageVM
        @ObservedObject private var racePageVM: RacePageVM
        @ObservedObject private var interestsPageVM: InterestsPageVM
        
        private var isNextEnabled: Bool {
            guard let page = BaseInfoPage(rawValue: viewModel.currentPage.rawValue) else { return false }
            
            switch page {
            case .namePage:
                return namePageVM.isValidate
            case .birthdayPage:
                return birthdayPageVM.isValidate
            case .racePage:
                return racePageVM.isValidate
            case .interestsForPage:
                return interestsPageVM.isValidate
            }
        }
        
        private var spacingScale: CGFloat { 
            viewModel.isKeyboardVisible ? 0.3 : 1.0
        }
        
        private var spacingScaleForButton: CGFloat {
            viewModel.isKeyboardVisible ? 0.25 : 1.0
        }
        
        init(
            viewModel: ViewModel,
            namePageVM: NamePageVM,
            birthdayPageVM: BirthdayPageVM,
            racePageVM: RacePageVM,
            interestsPageVM: InterestsPageVM,
        ) {
            self._viewModel = ObservedObject(wrappedValue: viewModel)
            self._namePageVM = ObservedObject(wrappedValue: namePageVM)
            self._birthdayPageVM = ObservedObject(wrappedValue: birthdayPageVM)
            self._racePageVM = ObservedObject(wrappedValue: racePageVM)
            self._interestsPageVM = ObservedObject(wrappedValue: interestsPageVM)
        }
        
        var body: some View {
            ZStack {
                Color.CommonColors.myAppWhiteBackground
                    .ignoresSafeArea()
                    .onTapGesture {
                        UIApplication.shared.endEditing()
                    }
                
                VStack(spacing: 0) {
                    VStack(spacing: 0) {
                        ///1. Logo
                        if let image = UIImage(named: content.logo) {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                .figmaFrame(width: 250, height: 150)
                                .figmaPadding(top: padding.logo.value)
                                .onTapGesture {
                                    UIApplication.shared.endEditing()
                                }
                        }
                        
                        BackButtonView(
                            scaleSize: spacingScale,
                            isVisible: viewModel.currentPage.rawValue > 0,
                            action: {
                                withAnimation(.easeInOut(duration: 0.45)) {
                                    viewModel.goBack()
                                }
                            }
                        )
                        .figmaPadding(top: padding.backButton.value * spacingScale)
                        
                        ///2. Dynamic content view
                        VStack {
                            TabView(selection: $viewModel.currentPage) {
                                ForEach(BaseInfoPage.allCases, id: \.self) { page in
                                    pageContent(for: page)
                                        .tag(page)
                                        .frame(maxHeight: .infinity, alignment: .top)
                                }
                            }
                            .tabViewStyle(.page(indexDisplayMode: .never))
                            .highPriorityGesture(
                                DragGesture(minimumDistance: 10),
                                including: .gesture
                            )
                        }
                        .figmaPadding(top: padding.dynamicView.value * spacingScale)
                        
                        Spacer()
                    }
                    
                    VStack(spacing: 0) {
                        ///7. Button Next
                        Button {
                            let isKeyboardWasVisible = viewModel.isKeyboardVisible
                            UIApplication.shared.endEditing()
                            
                            Task { @MainActor in
                                if isKeyboardWasVisible {
                                    try? await Task.sleep(nanoseconds: 300_000_000)
                                }
                            
                                if viewModel.currentPage.rawValue < (viewModel.totalPages - 1) {
                                    withAnimation(.easeInOut(duration: 0.45)) {
                                        viewModel.goNext()
                                    }
                                } else {
                                    viewModel.commitAllToDraft(
                                        fullName: namePageVM.fullName,
                                        birthday: birthdayPageVM.birthday,
                                        race: racePageVM.race,
                                        statuses: interestsPageVM.statuses
                                    )
                                
                                    viewModel.requestLocationAndRoute()
                                }
                            }
                        } label: {
                            Text(content.nextButton)
                                .figmaFont(size: 18, style: .semiBold)
                                .foregroundStyle(
                                    isNextEnabled ? Color.CommonColors.myAppWhiteBackground :
                                        Color.CommonColors.myAppFish)
                                .figmaFrame(width: 350, height: 60)
                                .background {
                                    RoundedRectangle(cornerRadius: 10)
                                        .strokeBorder(Color.CommonColors.myAppFish, lineWidth: 2)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(isNextEnabled ? Color.CommonColors.myAppFish : .white)
                                        )
                                }
                        }
                        .figmaPadding(bottom: padding.nextButton.value / spacingScaleForButton)
                        .disabled(!isNextEnabled)
                        
                        ///8. Page control
                        HStack(spacing: 0) {
                            ForEach(BaseInfoPage.allCases, id: \.self) {index in
                                Circle()
                                    .foregroundStyle(index.rawValue == viewModel.currentPage.rawValue ? Color.CommonColors.myAppGreen : Color.CommonColors.myAppOrange)
                                    .figmaFrame(width: 10)
                                    .figmaPadding(horizontal: 8)
                            }
                        }
                        .figmaPadding(bottom: padding.pageControl.value)
                    }
                    .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { _ in
                        viewModel.isKeyboardVisible = true
                    }
                    .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                        viewModel.isKeyboardVisible = false
                    }
                }
                .ignoresSafeArea(edges: .top)
                .figmaPadding(horizontal: 20)
            }
            .autoFigmaScaled()
            .animation(.easeOut(duration: 0.25), value: viewModel.isKeyboardVisible)
        }
        
        
        @ViewBuilder
        private func pageContent(for page: BaseInfoPage) -> some View {
            Group {
                switch page {
                case .namePage:
                    NamePage(
                        viewModel: namePageVM,
                        padding: padding,
                        isKeyboardVisible: $viewModel.isKeyboardVisible
                    )
                case .birthdayPage:
                    BirthdayPage(
                        viewModel: birthdayPageVM,
                        padding: padding
                    )
                case .racePage:
                    RacePage(
                        viewModel: racePageVM,
                        padding: padding
                    )
                case .interestsForPage:
                    InterestsPage(
                        viewModel: interestsPageVM
                    )
                }
            }
            .background(.clear)
        }
    }
}

// MARK: - Preview
#Preview {
    let router = Navigation.Router()
    
    FirstProfile.CreateProfile.BaseInfo.BaseInfoView(
        viewModel: FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModel(
            profileCreationDataService: FirstProfile.ProfileCreationDataService(),
            locationService: FirstProfile.LocationService(),
            router: FirstProfile.CreateProfile.Flow(coordinator: nil, router: router, startScreen: .baseInfo)
        ),
        namePageVM: FirstProfile.CreateProfile.BaseInfo.NamePageViewModel(),
        birthdayPageVM: FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModel(),
        racePageVM: FirstProfile.CreateProfile.BaseInfo.RacePageViewModel(),
        interestsPageVM: FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModel()
    )
}

