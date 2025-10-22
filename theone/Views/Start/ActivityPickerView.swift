import SwiftUI

struct ActivityPickerView: View {
	let onSelect: (ActivityType) -> Void

	var body: some View {
		NavigationStack {
			List(ActivityType.allCases) { type in
				Button {
					onSelect(type)
				} label: {
					HStack {
						Text(type.rawValue)
						Spacer()
						Image(systemName: "chevron.right")
							.foregroundColor(.secondary)
					}
				}
			}
			.navigationTitle("Välj aktivitet")
		}
	}
}

struct ActivityPickerView_Previews: PreviewProvider {
	static var previews: some View {
		ActivityPickerView { _ in }
	}
}


