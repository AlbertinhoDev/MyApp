import SwiftUI

extension Main.Chat5.Profile {
    struct ProfileView: View {
        var viewModel: Main.Chat5.Profile.ViewModelLogic
        
        var body: some View {
            Button {
                viewModel.nextScreen(screen: .settings)
            } label: {
                Text("Settings")
            }
        }
    }
}

