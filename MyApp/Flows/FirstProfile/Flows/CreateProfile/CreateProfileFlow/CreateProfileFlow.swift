// MARK: - First Profile Create Profile Coordinator Flow

import Combine
import SwiftUI

extension FirstProfile.CreateProfile {
    struct Flow<R: Navigation.RoutingLogic> {
        private var coordinator: FirstProfile.FlowCoordinator?
        @ObservedObject var router: R
        private let startScreen: FirstProfile.CreateProfile.Screens
        private let baseInfoAssembly: FirstProfile.CreateProfile.BaseInfo.Assembly
        private let locationAssembly: FirstProfile.CreateProfile.Location.Assembly
        private let aboutMeAssembly: FirstProfile.CreateProfile.AboutMe.Assembly
        private let diContainer: FirstProfile.DiContainerLogic
        
        init(
            coordinator: FirstProfile.FlowCoordinator?,
            router: R,
            startScreen: FirstProfile.CreateProfile.Screens,
            baseInfoAssembly: FirstProfile.CreateProfile.BaseInfo.Assembly = FirstProfile.CreateProfile.BaseInfo.Assembly(),
            locationAssembly: FirstProfile.CreateProfile.Location.Assembly = FirstProfile.CreateProfile.Location.Assembly(),
            aboutMeAssembly: FirstProfile.CreateProfile.AboutMe.Assembly = FirstProfile.CreateProfile.AboutMe.Assembly(),
            diContainer: FirstProfile.DiContainerLogic = FirstProfile.DiContainer()
        ) {
            self.coordinator = coordinator
            self.router = router
            self.startScreen = startScreen
            self.baseInfoAssembly = baseInfoAssembly
            self.locationAssembly = locationAssembly
            self.aboutMeAssembly = aboutMeAssembly
            self.diContainer = diContainer
        }
    }
}

extension FirstProfile.CreateProfile.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: FirstProfile.CreateProfile.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
    
    @ViewBuilder
    private func makeScreen(for screen: FirstProfile.CreateProfile.Screens) -> some View {
        Group {
            switch screen {
            case .baseInfo:
                FirstProfile.CreateProfile.BaseInfo.BaseInfoView(
                    viewModel: baseInfoAssembly.makeBaseInfoViewModel(
                        profileCreationDataService: diContainer.profileCreationDataService,
                        locationService: diContainer.locationService,
                        router: self),
                    namePageVM: baseInfoAssembly.namePageVM,
                    birthdayPageVM: baseInfoAssembly.birthdayPageVM,
                    racePageVM: baseInfoAssembly.racePageVM,
                    interestsPageVM: baseInfoAssembly.interestsPageVM
                )
            case .aboutMe:
                FirstProfile.CreateProfile.AboutMeView(
                    viewModel: aboutMeAssembly.makeAboutMeViewModel(router: self)
                )
            case .loadPhoto:
                Text("loadPhoto")
            case .repeatGeolocationRequest:
                FirstProfile.CreateProfile.Location.RepeatGeolocationRequestView(
                    viewModel: locationAssembly.makeLocationViewModel(router: self)
                )
            case .warning:
                FirstProfile.CreateProfile.Location.WarningView(viewModel: locationAssembly.makeLocationViewModel(router: self))
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

extension FirstProfile.CreateProfile.Flow: FirstProfile.CreateProfile.RoutingLogic {
    func nextScreen(screen: FirstProfile.CreateProfile.Screens) {
        router.push(screen)
    }
    
    func previousView() {
        router.pop()
    }
}

