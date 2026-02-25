// MARK: - Settings for BackButtonView

import SwiftUI

struct BackButtonView: View {
    var scaleSize: CGFloat?
    let isVisible: Bool
    let action: () -> Void
    private let content = GlobalContent.self
        
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(Color.OnboardingColors.myAppBackButton)
                    .figmaFrame(width: 45 * (scaleSize ?? 1))
                    .figmaFrame(height: 45 * (scaleSize ?? 1))
                
                Image(systemName: content.arrowLeft)
                    .figmaFont(size: 22 * (scaleSize ?? 1), style: .medium)
                    .foregroundColor(Color.CommonColors.myAppGrey)
            }
        }
        .opacity(isVisible ? 1 : 0)
        .buttonStyle(.plain)
    }
}

