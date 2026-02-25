// MARK: - Global Application Flow Factory

import SwiftUI

final class AppFlowFactory {
    private let userDefaultsService: Login.UserDefaultsServiceLogic
    
    init(
        userDefaultsService: Login.UserDefaultsServiceLogic = Login.UserDefaultsService()
    ) {
        self.userDefaultsService = userDefaultsService
    }
}

extension AppFlowFactory {
    private func showOboardOrAuthFlow() -> Login.Flows {
        if fetchOnboardStatus() {
            return .onboard
        } else {
            return .auth
        }
    }
    
    private func fetchOnboardStatus() -> Bool {
        userDefaultsService.get(forKey: Constants.LoginConstants.onboardStatusDefaultsKey.value, defaultValue: true)
    }
}

extension AppFlowFactory: AppFlowFactoryLogic {
    func createLoginFlow(appCoordinator: AppCoordinator) -> Login.Flow {
        let coordinator = Login.FlowCoordinator(
            currentFlow: showOboardOrAuthFlow(),
            appCoordinator: appCoordinator
        )
        return Login.Flow(coordinator: coordinator)
    }
    
    func createMainFlow(appCoordinator: AppCoordinator) -> Main.Flow {
        let coordinator = Main.FlowCoordinator(
            appCoordinator: appCoordinator
        )
        return Main.Flow(coordinator: coordinator)
    }
    
    func createFirstProfileFlow(appCoordinator: AppCoordinator) -> FirstProfile.Flow {
        let coordinator = FirstProfile.FlowCoordinator(
            appCoordinator: appCoordinator,
            currentFlow: .createProfile
        )
        return FirstProfile.Flow(coordinator: coordinator)
    }
}
