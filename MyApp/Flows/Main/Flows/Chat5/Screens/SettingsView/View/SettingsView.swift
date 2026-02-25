import SwiftUI

extension Main.Chat5.Settings {
    struct SettingsView: View {
        var viewModel: Main.Chat5.Settings.ViewModelLogic
        
        init(
            viewModel: Main.Chat5.Settings.ViewModelLogic
        ) {
            self.viewModel = viewModel
        }
        
        var body: some View {
            Button {
                viewModel.logout()
            } label: {
                Text("Logout")
            }
        }
    }
}

