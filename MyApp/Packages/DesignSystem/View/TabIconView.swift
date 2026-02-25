import SwiftUI

struct TabIconView: View {
    let tab: Main.Flows
    let isSelected: Bool
    
    var body: some View {
        Image(tab.icon)
            .resizable()
            .renderingMode(.template)
            .aspectRatio(contentMode: .fit)
    }
}
