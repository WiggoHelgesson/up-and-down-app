import Foundation
import Combine

final class AuthViewModel: ObservableObject {
	@Published var isAuthenticated: Bool = false

	func signUp(name: String, email: String, password: String) {
		// Mock: accept any non-empty input
		guard !name.isEmpty, !email.isEmpty, !password.isEmpty else { return }
		isAuthenticated = true
	}

	func logOut() {
		isAuthenticated = false
	}
}


