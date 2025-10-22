import SwiftUI

struct SplashScreenView: View {
    @State private var isAnimating = false
    @State private var showText = false
    let onComplete: () -> Void
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Logo
                Image("13")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 120, height: 120)
                    .scaleEffect(isAnimating ? 1.0 : 0.8)
                    .opacity(isAnimating ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 1.0), value: isAnimating)
                
                // Text
                if showText {
                    Text("Träna, Bli belönad")
                        .font(.system(size: 24, weight: .medium, design: .default))
                        .foregroundColor(.white)
                        .opacity(showText ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.8), value: showText)
                }
            }
        }
        .onAppear {
            // Start animations
            withAnimation(.easeInOut(duration: 1.0)) {
                isAnimating = true
            }
            
            // Show text after logo animation
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    showText = true
                }
            }
            
            // Complete splash screen after delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                onComplete()
            }
        }
    }
}

struct SplashScreenView_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreenView {
            // Preview completion
        }
    }
}