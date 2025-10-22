import SwiftUI

struct ProfileView: View {
	@EnvironmentObject var auth: AuthViewModel

	var body: some View {
		NavigationStack {
			Form {
				Section(header: Text("Konto")) {
					Button("Logga ut") { auth.logOut() }
						.foregroundColor(.red)
				}
			}
			.navigationTitle("Profil")
		}
	}
}

struct ProfileView_Previews: PreviewProvider {
	static var previews: some View {
		ProfileView().environmentObject(AuthViewModel())
	}
}


