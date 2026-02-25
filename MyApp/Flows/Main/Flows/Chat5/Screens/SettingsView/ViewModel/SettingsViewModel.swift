extension Main.Chat5.Settings {
    final class ViewModel {
        private var flowRouter: Main.OutputMainRoutingLogic
        
        init(
            flowRouter: Main.OutputMainRoutingLogic
        ) {
            self.flowRouter = flowRouter
        }
    }
}

extension Main.Chat5.Settings.ViewModel: Main.Chat5.Settings.ViewModelLogic {
    func logout() {
        flowRouter.logout()
    }
}
