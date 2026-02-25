import SwiftUI

struct CustomProgressView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.2)
                .ignoresSafeArea()
            
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: Color.white))
                .scaleEffect(1.0, anchor: .center)
                .padding()
                .background(
                    Rectangle()
                        .fill(Color.black.opacity(0.3))
                        .figmaCornerRadius(16)
                        .figmaFrame(width: 100, height: 100)
                )
                .shadow(radius: 10)
        }
    }
}

#Preview {
    CustomProgressView()
}
