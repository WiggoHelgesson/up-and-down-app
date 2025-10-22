import SwiftUI

struct SignupView: View {
	@EnvironmentObject var auth: AuthViewModel
	@State private var name: String = ""
	@State private var email: String = ""
	@State private var password: String = ""

	var body: some View {
		Form {
			Section(header: Text("Skapa konto")) {
				TextField("Namn", text: $name)
					.textContentType(.name)
				TextField("E-post", text: $email)
					.textContentType(.emailAddress)
					.keyboardType(.emailAddress)
				SecureField("Lösenord", text: $password)
			}

			Section {
				Button("Skapa konto") {
					auth.signUp(name: name, email: email, password: password)
				}
				.buttonStyle(.borderedProminent)
				.disabled(name.isEmpty || email.isEmpty || password.isEmpty)
			}
		}
		.navigationTitle("Skapa konto")
	}
}

struct SignupView_Previews: PreviewProvider {
	static var previews: some View {
		SignupView().environmentObject(AuthViewModel())
	}
}


