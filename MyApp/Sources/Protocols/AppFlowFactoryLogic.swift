// MARK: - Application Flow Factory Protocol

protocol AppFlowFactoryLogic {
    func createLoginFlow(appCoordinator: AppCoordinator) -> Login.Flow
    func createMainFlow(appCoordinator: AppCoordinator) -> Main.Flow
    func createFirstProfileFlow(appCoordinator: AppCoordinator) -> FirstProfile.Flow
}
