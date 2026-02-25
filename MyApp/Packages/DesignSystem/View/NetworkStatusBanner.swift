// MARK: - Network Status Banner

import SwiftUI

struct NetworkStatusBanner: View {
    @EnvironmentObject var networkMonitor: NetworkMonitorManager
    @State private var isDismissed = false
    
    var body: some View {
        Group {
            if !networkMonitor.isConnected && !isDismissed {
                VStack(spacing: 8) {
                    Image(systemName: GlobalContent.wifiLogo)
                        .font(.title2)
                    
                    Text(GlobalContent.lowSignal)
                        .font(.headline)
                    
                    Text(GlobalContent.checkSignal)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .foregroundStyle(.white)
                .padding()
                .background(.red.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(radius: 10)
                .overlay(alignment: .topTrailing) {
                    Button {
                        withAnimation {
                            isDismissed = true
                        }
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 28, height: 28)
                            .background(Color.gray.opacity(0.7))
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                    .offset(x: 14, y: -14)
                        
                }
                .transition(.move(edge: .top).combined(with: .opacity))
                .zIndex(1)
                .padding(.top, 20)
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: networkMonitor.isConnected)
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: isDismissed)
        .onChange(of: networkMonitor.isConnected) { newValue, _ in
            if newValue {
                isDismissed = false
            }
        }
    }
}

#Preview {
    NetworkStatusBanner()
        .environmentObject(NetworkMonitorManager())
}
