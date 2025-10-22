import SwiftUI

struct OnboardingView: View {
	@EnvironmentObject var auth: AuthViewModel

	var body: some View {
		NavigationStack {
			VStack(spacing: 24) {
				Spacer()
				Text("up&down")
					.font(.largeTitle).bold()
				Text("Välkommen! Skapa ett konto för att komma igång.")
					.multilineTextAlignment(.center)
				Spacer()
				NavigationLink("Skapa konto") {
					SignupView()
				}
				.buttonStyle(.borderedProminent)
				.padding(.horizontal)
				Spacer()
			}
			.padding()
		}
	}
}

struct OnboardingView_Previews: PreviewProvider {
	static var previews: some View {
		OnboardingView().environmentObject(AuthViewModel())
	}
}


