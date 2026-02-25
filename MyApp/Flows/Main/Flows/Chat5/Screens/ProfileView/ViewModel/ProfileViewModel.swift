extension Main.Chat5.Profile {
    final class ViewModel {
        private var router: Main.Chat5.RoutingLogic
        
        init(
            router: Main.Chat5.RoutingLogic
        ) {
            self.router = router
        }
    }
}

extension Main.Chat5.Profile.ViewModel: Main.Chat5.Profile.ViewModelLogic {
    func nextScreen(screen: Main.Chat5.Screens) {
        router.nextScreen(screen: screen)
    }
}
