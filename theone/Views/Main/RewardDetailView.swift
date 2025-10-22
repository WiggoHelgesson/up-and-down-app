import SwiftUI

struct RewardDetailView: View {
    let reward: Reward
    @Binding var userPoints: Int
    @Environment(\.dismiss) private var dismiss
    @State private var showingCheckout = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Cover Image
                    if let imageUrl = reward.imageUrl, !imageUrl.hasPrefix("http") {
                        Image(imageUrl)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 250)
                            .clipped()
                            .cornerRadius(12)
                    } else {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 250)
                            .cornerRadius(12)
                    }
                    
                    // Title and Description
                    VStack(alignment: .leading, spacing: 12) {
                        Text(reward.title)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text(reward.description)
                            .font(.headline)
                            .foregroundColor(.blue)
                        
                        Text(reward.companyDescription)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .lineSpacing(4)
                    }
                    
                    // Points Info
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("Kostar \(reward.cost) poäng")
                            .font(.headline)
                        Spacer()
                        Text("Du har \(userPoints) poäng")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Belöning")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Tillbaka") {
                        dismiss()
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                // Action Button
                VStack(spacing: 0) {
                    Divider()
                    
                    Button(action: {
                        if !reward.isClaimed && userPoints >= reward.cost {
                            showingCheckout = true
                        }
                    }) {
                        HStack {
                            if reward.isClaimed {
                                Text("Redan hämtat")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.green)
                            } else if userPoints >= reward.cost {
                                Text("Hämta rabatt")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                            } else {
                                Text("Behöver \(reward.cost) poäng")
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.red)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(reward.isClaimed ? Color.green.opacity(0.2) : 
                                     userPoints >= reward.cost ? Color.blue : Color.red.opacity(0.2))
                        )
                    }
                    .disabled(reward.isClaimed || userPoints < reward.cost)
                    .padding()
                }
                .background(Color(UIColor.systemBackground))
            }
        }
        .sheet(isPresented: $showingCheckout) {
            CheckoutView(reward: reward, userPoints: $userPoints)
        }
    }
}

struct RewardDetailView_Previews: PreviewProvider {
    static var previews: some View {
        RewardDetailView(
            reward: Reward(
                title: "PLIKT GOLF",
                description: "20% rabatt på alla golfklubbor",
                companyDescription: "PLIKT GOLF är Sveriges ledande golfbutik med över 30 års erfarenhet av att leverera högkvalitativa golfprodukter till golfentusiaster över hela landet.",
                imageUrl: "1",
                logoUrl: "1",
                category: "Golf",
                discountCode: "PLIKT20"
            ),
            userPoints: .constant(1000)
        )
    }
}