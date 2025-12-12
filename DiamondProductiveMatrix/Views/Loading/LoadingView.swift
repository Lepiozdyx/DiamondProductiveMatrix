import SwiftUI

struct LoadingView: View {
    @State private var loading: CGFloat = 0
    
    var body: some View {
        ZStack {
            Image(.icon)
                .resizable()
                .ignoresSafeArea()
                .blur(radius: 10, opaque: true)
            
            Image(.diamond)
                .resizable()
                .scaledToFit()
                .frame(height: 250)
                .scaleEffect(0.9 + (loading * 0.1))
            
            ProgressView()
                .scaleEffect(1.5)
                .offset(y: -5)
            
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                loading = 1
            }
        }
    }
}

#Preview {
    LoadingView()
}
