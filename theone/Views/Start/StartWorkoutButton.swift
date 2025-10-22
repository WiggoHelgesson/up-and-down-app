import SwiftUI

struct StartWorkoutButton: View {
	let action: () -> Void

	var body: some View {
		Button(action: action) {
			Text("Starta pass")
				.font(.headline).bold()
				.padding(.horizontal, 24)
				.padding(.vertical, 14)
		}
		.background(.blue)
		.foregroundColor(.white)
		.clipShape(Capsule())
		.shadow(radius: 6)
	}
}

struct StartWorkoutButton_Previews: PreviewProvider {
	static var previews: some View {
		StartWorkoutButton(action: {})
	}
}


