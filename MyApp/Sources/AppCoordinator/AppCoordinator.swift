// MARK: - Main Application Coordinator

import SwiftUI

@Observable
final class AppCoordinator {
    private var currentAppFlow: AppFlows
    private let factory: AppFlowFactoryLogic
    private let decideInitialFlow: DecideInitialFlowUseCaseLogic
    private let logout: LogoutUseCaseLogic
    
    init(
        currentFlow: AppFlows = .checkingAuth,
        factory: AppFlowFactoryLogic = AppFlowFactory(),
        decideInitialFlow: DecideInitialFlowUseCaseLogic = DecideInitialFlowUseCase(),
        logout: LogoutUseCaseLogic = LogoutUseCase()
    ) {
        self.currentAppFlow = currentFlow
        self.factory = factory
        self.decideInitialFlow = decideInitialFlow
        self.logout = logout
        
        Task { @MainActor in
            await self.checkAuthenticationAndDecideFlow()
        }
    }
}

extension AppCoordinator: CoordinatorLogic {
    func start() -> some View {
        Group {
            switch currentAppFlow {
            case .login:
                factory.createLoginFlow(appCoordinator: self)
            case .main:
                factory.createMainFlow(appCoordinator: self)
            case .checkingAuth:
                Color.clear
            case .firstProfile:
                factory.createFirstProfileFlow(appCoordinator: self)
            }
        }
        .animation(.easeInOut, value: currentAppFlow)
    }
}

extension AppCoordinator {
    func showLoginFlow() {
        currentAppFlow = .login
    }
    
    func showFirstProfileFlow() {
        currentAppFlow = .firstProfile
    }
    
    func showCheckingView() {
        currentAppFlow = .checkingAuth
    }
    
    func showMainFlow() {
        currentAppFlow = .main
    }
    
    func showMainOrFirstProfileFlow() {
        Task {
            await checkAuthenticationAndDecideFlow()
        }
    }
    
    func cleanKeyChainStorage() async {
        await logout.execute()
    }
    
    private func checkAuthenticationAndDecideFlow() async {
        switch await decideInitialFlow.execute() {
        case .checkingAuth:
            showCheckingView()
        case .login:
            showLoginFlow()
        case .main:
            showMainFlow()
        case .firstProfile:
            showFirstProfileFlow()
        }
    }
}
