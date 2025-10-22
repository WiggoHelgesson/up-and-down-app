import SwiftUI
import MapKit

struct TrackingView: View {
	@ObservedObject var viewModel: TrackingViewModel
	@Environment(\.dismiss) private var dismiss
	@State private var cameraPosition: MapCameraPosition = .automatic
	@State private var region = MKCoordinateRegion()
	@State private var showStopConfirm = false
	@EnvironmentObject var store: WorkoutStore

	var body: some View {
		VStack(spacing: 0) {
			metrics
			map
			controls
		}
		.onAppear {
			viewModel.requestPermissions()
			viewModel.start()
		}
		.confirmationDialog("Avsluta pass?", isPresented: $showStopConfirm) {
			Button("Avsluta", role: .destructive) {
				let workout = viewModel.stop()
				store.add(workout)
				dismiss()
			}
			Button("Fortsätt", role: .cancel) { }
		}
		.navigationBarBackButtonHidden(true)
	}

	private var metrics: some View {
		VStack(spacing: 8) {
			Text(viewModel.activity.rawValue)
				.font(.headline)
			HStack(spacing: 24) {
				metricBlock(title: "Tid", value: formatTime(viewModel.elapsedSeconds))
				metricBlock(title: "Distans", value: String(format: "%.2f km", viewModel.totalDistanceMeters/1000))
				let pace = currentPace()
				metricBlock(title: "Tempo", value: pace)
			}
		}
		.padding()
	}

	private var map: some View {
		Map(position: $cameraPosition) {
			if let first = viewModel.routeCoordinates.first {
				let polyline = viewModel.routeCoordinates
				MapPolyline(coordinates: polyline)
					.stroke(.blue, lineWidth: 4)
				Annotation("Start", coordinate: first) { Circle().fill(.green).frame(width: 10, height: 10) }
				if let last = viewModel.routeCoordinates.last {
					Annotation("Nu", coordinate: last) { Circle().fill(.blue).frame(width: 10, height: 10) }
				}
			}
		}
		.onChange(of: viewModel.routeCoordinates) { _, coords in
			guard let last = coords.last else { return }
			withAnimation { cameraPosition = .region(MKCoordinateRegion(center: last, span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005))) }
		}
		.frame(maxHeight: .infinity)
	}

	private var controls: some View {
		HStack(spacing: 16) {
			if viewModel.isPaused {
				Button {
					viewModel.resume()
				} label: { controlLabel("Fortsätt", systemImage: "play.fill", color: .green) }
			} else {
				Button {
					viewModel.pause()
				} label: { controlLabel("Pausa", systemImage: "pause.fill", color: .orange) }
			}

			Button(role: .destructive) {
				showStopConfirm = true
			} label: { controlLabel("Avsluta", systemImage: "stop.fill", color: .red) }
		}
		.padding()
		.background(.ultraThinMaterial)
	}

	private func controlLabel(_ title: String, systemImage: String, color: Color) -> some View {
		Label(title, systemImage: systemImage)
			.font(.headline)
			.padding(.horizontal, 16)
			.padding(.vertical, 10)
			.background(color.opacity(0.15))
			.clipShape(Capsule())
	}

	private func metricBlock(title: String, value: String) -> some View {
		VStack { Text(value).font(.system(size: 28, weight: .bold, design: .rounded)); Text(title).foregroundColor(.secondary) }
	}

	private func formatTime(_ seconds: Int) -> String {
		let h = seconds / 3600
		let m = (seconds % 3600) / 60
		let s = seconds % 60
		if h > 0 { return String(format: "%d:%02d:%02d", h, m, s) }
		return String(format: "%d:%02d", m, s)
	}

	private func currentPace() -> String {
		let meters = max(viewModel.totalDistanceMeters, 1)
		let paceSecondsPerKm = Double(viewModel.elapsedSeconds) / (meters / 1000)
		let m = Int(paceSecondsPerKm) / 60
		let s = Int(paceSecondsPerKm) % 60
		return String(format: "%d:%02d min/km", m, s)
	}
}

struct TrackingView_Previews: PreviewProvider {
	static var previews: some View {
		TrackingView(viewModel: TrackingViewModel(activity: .running)).environmentObject(WorkoutStore())
	}
}


