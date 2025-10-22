import SwiftUI

@main
struct UpAndDownApp: App {
	@StateObject private var auth = AuthViewModel()
	@State private var showSplash = true

	var body: some Scene {
		WindowGroup {
			Group {
				if showSplash {
					SplashScreenView {
						showSplash = false
					}
				} else if auth.isAuthenticated {
					MainTabView()
						.environmentObject(auth)
				} else {
					OnboardingView()
						.environmentObject(auth)
				}
			}
		}
	}
}


