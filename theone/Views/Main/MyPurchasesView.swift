import SwiftUI

struct MyPurchasesView: View {
    @State private var purchasedRewards: [Reward] = []
    
    var body: some View {
        NavigationStack {
            VStack {
                if purchasedRewards.isEmpty {
                    // Empty State
                    VStack(spacing: 20) {
                        Image(systemName: "bag.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("Inga köp än")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                        
                        Text("Dina köpta belöningar kommer att visas här")
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    // Purchased Rewards List
                    List(purchasedRewards) { reward in
                        PurchasedRewardRow(reward: reward)
                    }
                }
            }
            .navigationTitle("Mina köp")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct PurchasedRewardRow: View {
    let reward: Reward
    
    var body: some View {
        HStack(spacing: 16) {
            // Reward Image
            if let imageUrl = reward.imageUrl, !imageUrl.hasPrefix("http") {
                Image(imageUrl)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 60, height: 60)
                    .clipped()
                    .cornerRadius(8)
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .cornerRadius(8)
            }
            
            // Reward Info
            VStack(alignment: .leading, spacing: 4) {
                Text(reward.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(reward.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                if let discountCode = reward.discountCode {
                    Text("Kod: \(discountCode)")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.blue)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(4)
                }
            }
            
            Spacer()
            
            // Status
            VStack(alignment: .trailing) {
                Text("Köpt")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.green)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(8)
            }
        }
        .padding(.vertical, 4)
    }
}

struct MyPurchasesView_Previews: PreviewProvider {
    static var previews: some View {
        MyPurchasesView()
    }
}