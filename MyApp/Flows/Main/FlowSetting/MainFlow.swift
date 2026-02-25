//MARK: - Main flow
import Combine
import SwiftUI

extension Main {
    struct Flow: View{
        @Bindable var coordinator: Main.FlowCoordinator
        @StateObject var chatRouter: Navigation.Router = .init()
        @StateObject var chat2Router: Navigation.Router = .init()
        @StateObject var chat3Router: Navigation.Router = .init()
        @StateObject var chat4Router: Navigation.Router = .init()
        @StateObject var chat5Router: Navigation.Router = .init()
        
        init(
            coordinator: Main.FlowCoordinator
        ) {
            self.coordinator = coordinator
            setupTabBarShadow()
        }
        
        var body: some View {
            TabView(selection: $coordinator.selectedTab) {
                ForEach(Main.Flows.allCases, id: \.self) { tab in
                    tabFlow(for: tab)
                        .tabItem {
                            TabIconView(tab: tab, isSelected: coordinator.selectedTab == tab)
                        }
                        .tag(tab)
                }
            }
            .onChange(of: coordinator.selectedTab) { newTab, _ in
                resetRouter(for: newTab)
            }
            .onAppear {
                resetAll()
            }
            .tint(Color.MainColors.TabBarColors.active)
        }
        
        private func setupTabBarShadow() {
            let appearance = UITabBarAppearance()
            appearance.shadowColor = UIColor.clear
            appearance.shadowImage = UIImage()
            appearance.configureWithDefaultBackground()
            appearance.backgroundColor = UIColor.systemBackground
            appearance.shadowImage = UIImage.gradientShadow(height: 5, opacity: 0.03)
            appearance.backgroundImage = UIImage()
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

extension Main.Flow {
    @ViewBuilder
    private func tabFlow(for tab: Main.Flows) -> some View {
        switch tab {
        case .chat:
            Main.Chat.Flow(
                startScreen: .chat,
                router: chatRouter
            )
            .start()
        case .chat2:
            Main.Chat.Flow(
                startScreen: .chat,
                router: chat2Router
            )
            .start()
        case .chat3:
            Main.Chat.Flow(
                startScreen: .chat,
                router: chat3Router
            )
            .start()
        case .chat4:
            Main.Chat.Flow(
                startScreen: .chat,
                router: chat4Router
            )
            .start()
        
        case .chat5:
            Main.Chat5.Flow(
                startScreen: .profile,
                router: chat5Router,
                coordinator: coordinator
            )
            .start()
        }
    }
    
    private func resetAll() {
        [chatRouter, chat2Router, chat3Router, chat4Router, chat5Router]
            .forEach { $0.popToRoot() }
    }
    
    private func resetRouter(for tab: Main.Flows) {
        router(for: tab)?.popToRoot()
    }
    
    private func router(for tab: Main.Flows) -> Navigation.Router? {
        switch tab {
        case .chat:     return chatRouter
        case .chat2:      return chat2Router
        case .chat3:  return chat3Router
        case .chat4:       return chat4Router
        case .chat5:    return chat5Router
        }
    }
}

