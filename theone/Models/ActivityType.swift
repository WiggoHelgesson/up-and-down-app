import Foundation

enum ActivityType: String, CaseIterable, Identifiable, Codable {
	case running = "Löpning"
	case walking = "Promenad"
	case golf = "Golf"
	case mountain = "Bestig berg"

	var id: String { rawValue }
}


