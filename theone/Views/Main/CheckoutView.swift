import SwiftUI

struct CheckoutView: View {
    let reward: Reward
    @Binding var userPoints: Int
    @Environment(\.dismiss) private var dismiss
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var city = ""
    @State private var showingSuccess = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                // Reward Info
                VStack(alignment: .leading, spacing: 12) {
                    Text("Bekräfta köp")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    HStack {
                        if let imageUrl = reward.imageUrl, !imageUrl.hasPrefix("http") {
                            Image(imageUrl)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 60, height: 60)
                                .clipped()
                                .cornerRadius(8)
                        }
                        
                        VStack(alignment: .leading) {
                            Text(reward.title)
                                .font(.headline)
                            Text(reward.description)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            Text("\(reward.cost) poäng")
                                .font(.headline)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                }
                
                // Form Fields
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Förnamn")
                            .font(.headline)
                        TextField("Ange ditt förnamn", text: $firstName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Efternamn")
                            .font(.headline)
                        TextField("Ange ditt efternamn", text: $lastName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("E-post")
                            .font(.headline)
                        TextField("Ange din e-postadress", text: $email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Stad")
                            .font(.headline)
                        TextField("Ange din stad", text: $city)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                }
                
                Spacer()
                
                // Confirm Button
                Button(action: {
                    if !firstName.isEmpty && !lastName.isEmpty && !email.isEmpty && !city.isEmpty {
                        userPoints -= reward.cost
                        showingSuccess = true
                    }
                }) {
                    Text("Bekräfta köp")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(isFormValid ? Color.blue : Color.gray)
                        )
                }
                .disabled(!isFormValid)
                .padding(.bottom)
            }
            .padding()
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Tillbaka") {
                        dismiss()
                    }
                }
            }
        }
        .sheet(isPresented: $showingSuccess) {
            SuccessView(reward: reward)
        }
    }
    
    private var isFormValid: Bool {
        !firstName.isEmpty && !lastName.isEmpty && !email.isEmpty && !city.isEmpty
    }
}

struct CheckoutView_Previews: PreviewProvider {
    static var previews: some View {
        CheckoutView(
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