import SwiftUI

struct Reward: Identifiable, Codable {
    let id = UUID()
    let title: String
    let description: String
    let companyDescription: String
    let imageUrl: String?
    let logoUrl: String?
    let category: String
    let discountCode: String?
    let isClaimed: Bool
    let cost: Int
    
    init(title: String, description: String, companyDescription: String, imageUrl: String? = nil, logoUrl: String? = nil, category: String, discountCode: String? = nil, isClaimed: Bool = false, cost: Int = 200) {
        self.title = title
        self.description = description
        self.companyDescription = companyDescription
        self.imageUrl = imageUrl
        self.logoUrl = logoUrl
        self.category = category
        self.discountCode = discountCode
        self.isClaimed = isClaimed
        self.cost = cost
    }
}

struct RewardsView: View {
    @State private var selectedCategory = "Alla belöningar"
    @State private var userPoints = 1000 // Simulerad användarpunkt
    @State private var showingRewardDetail = false
    @State private var selectedReward: Reward?
    
    let categories = ["Alla belöningar", "Golf", "Löpning", "Gym", "Cykling", "Simning"]
    
    let promoImages = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"]
    
    let allRewards = [
        // Golf
        Reward(title: "PLIKT GOLF", description: "20% rabatt på alla golfklubbor", companyDescription: "PLIKT GOLF är Sveriges ledande golfbutik med över 30 års erfarenhet av att leverera högkvalitativa golfprodukter till golfentusiaster över hela landet.", imageUrl: "1", logoUrl: "1", category: "Golf", discountCode: "PLIKT20"),
        Reward(title: "Lone Golf", description: "15% rabatt på golfutrustning", companyDescription: "Lone Golf erbjuder premium golfutrustning och personlig service för alla nivåer av golfspelare.", imageUrl: "2", logoUrl: "2", category: "Golf", discountCode: "LONE15"),
        
        // Löpning
        Reward(title: "Nike Running", description: "25% rabatt på löparskor", companyDescription: "Nike är världens ledande sportvarumärke med fokus på innovation och prestanda för alla typer av löpare.", imageUrl: "3", logoUrl: "3", category: "Löpning", discountCode: "NIKE25"),
        Reward(title: "Adidas Running", description: "20% rabatt på löparutrustning", companyDescription: "Adidas kombinerar tysk ingenjörskonst med sportens passion för att skapa banbrytande löparutrustning.", imageUrl: "4", logoUrl: "4", category: "Löpning", discountCode: "ADIDAS20"),
        Reward(title: "Zen energy (10% rabatt)", description: "10% rabatt på energidrycker", companyDescription: "Zen energy erbjuder naturliga energidrycker för att ge dig den extra energin du behöver för dina träningspass.", imageUrl: "12", logoUrl: "12", category: "Löpning", discountCode: "ZEN10"),
        
        // Gym
        Reward(title: "PUMPLABS", description: "30% rabatt på proteinshakes", companyDescription: "PUMPLABS är specialister på högkvalitativa proteinshakes och kosttillskott för seriösa träningsentusiaster.", imageUrl: "5", logoUrl: "5", category: "Gym", discountCode: "PUMP30"),
        Reward(title: "Gymshark", description: "25% rabatt på träningskläder", companyDescription: "Gymshark har revolutionerat träningskläder med sitt fokus på kvalitet, komfort och stil för moderna fitnessentusiaster.", imageUrl: "6", logoUrl: "6", category: "Gym", discountCode: "GYM25"),
        Reward(title: "Zen energy (10% rabatt)", description: "10% rabatt på energidrycker", companyDescription: "Zen energy erbjuder naturliga energidrycker för att ge dig den extra energin du behöver för dina träningspass.", imageUrl: "12", logoUrl: "12", category: "Gym", discountCode: "ZEN10"),
        
        // Cykling
        Reward(title: "Cykelcity", description: "20% rabatt på cyklar", companyDescription: "Cykelcity är din lokala cykelbutik med över 20 års erfarenhet av att hjälpa cyklister att hitta rätt utrustning.", imageUrl: "7", logoUrl: "7", category: "Cykling", discountCode: "CYKEL20"),
        Reward(title: "Bike24", description: "15% rabatt på cykelutrustning", companyDescription: "Bike24 erbjuder ett brett sortiment av cykelutrustning för alla typer av cyklister, från nybörjare till proffs.", imageUrl: "8", logoUrl: "8", category: "Cykling", discountCode: "BIKE15"),
        
        // Simning
        Reward(title: "Speedo", description: "25% rabatt på simutrustning", companyDescription: "Speedo är världens ledande varumärke inom simning med över 100 års erfarenhet av att skapa innovativa simprodukter.", imageUrl: "9", logoUrl: "9", category: "Simning", discountCode: "SPEEDO25"),
        Reward(title: "Arena", description: "20% rabatt på simkläder", companyDescription: "Arena kombinerar italiensk design med teknisk innovation för att skapa simkläder som förbättrar din prestanda i vattnet.", imageUrl: "10", logoUrl: "10", category: "Simning", discountCode: "ARENA20")
    ]
    
    var filteredRewards: [Reward] {
        if selectedCategory == "Alla belöningar" {
            return allRewards
        } else {
            return allRewards.filter { $0.category == selectedCategory }
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Promo Banner
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(promoImages, id: \.self) { imageName in
                            Image(imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 300, height: 150)
                                .clipped()
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 150)
                
                // Category Selector
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(categories, id: \.self) { category in
                            Button(action: {
                                selectedCategory = category
                            }) {
                                Text(category)
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(selectedCategory == category ? .white : .primary)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(selectedCategory == category ? Color.blue : Color.gray.opacity(0.2))
                                    )
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 16)
                
                // Rewards Grid
                ScrollView {
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        ForEach(filteredRewards) { reward in
                            RewardCard(reward: reward, userPoints: userPoints) {
                                selectedReward = reward
                                showingRewardDetail = true
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle(selectedCategory)
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showingRewardDetail) {
            if let reward = selectedReward {
                RewardDetailView(reward: reward, userPoints: $userPoints)
            }
        }
    }
}

struct RewardCard: View {
    let reward: Reward
    let userPoints: Int
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                // Cover Image
                ZStack(alignment: .topTrailing) {
                    if let imageUrl = reward.imageUrl, !imageUrl.hasPrefix("http") {
                        Image(imageUrl)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 120)
                            .clipped()
                            .cornerRadius(8)
                    } else {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 120)
                            .cornerRadius(8)
                    }
                    
                    // Points Badge
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("\(reward.cost)")
                            .font(.caption)
                            .fontWeight(.bold)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.black.opacity(0.7))
                    .cornerRadius(12)
                    .padding(8)
                }
                
                // Content
                VStack(alignment: .leading, spacing: 4) {
                    Text(reward.title)
                        .font(.headline)
                        .foregroundColor(.primary)
                        .lineLimit(2)
                    
                    Text(reward.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                    
                    Spacer()
                    
                    // Action Button
                    HStack {
                        if reward.isClaimed {
                            Text("Redan hämtat")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.green)
                        } else if userPoints >= reward.cost {
                            Text("Hämta rabatt")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                        } else {
                            Text("Behöver \(reward.cost) poäng")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.red)
                        }
                        Spacer()
                    }
                    .padding(.top, 4)
                }
                .padding(.horizontal, 8)
                .padding(.bottom, 8)
            }
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct RewardsView_Previews: PreviewProvider {
    static var previews: some View {
        RewardsView()
    }
}