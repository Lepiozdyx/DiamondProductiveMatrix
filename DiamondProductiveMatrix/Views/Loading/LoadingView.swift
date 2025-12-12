import SwiftUI

struct LoadingView: View {
    @State private var loading: CGFloat = 0
    
    var body: some View {
        ZStack {
            Image(.icon)
                .resizable()
                .ignoresSafeArea()
                .blur(radius: 10, opaque: true)
            
            VStack {
                Spacer()
                
                Image(.diamond)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 250)
                
                Spacer()
                
                ProgressView()
                    .scaleEffect(1.5)
                    .colorInvert()
                    .padding(.bottom)
            }
            
        }
        .onAppear {
            withAnimation(.linear(duration: 1)) {
                loading = 1
            }
        }
    }
}

#Preview {
    LoadingView()
}
