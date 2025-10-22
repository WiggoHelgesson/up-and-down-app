import SwiftUI

struct SuccessView: View {
    let reward: Reward
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Success Icon
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)
            
            // Success Message
            VStack(spacing: 16) {
                Text("Köp bekräftat!")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                Text("Din rabattkod är redo att användas")
                    .font(.headline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            
            // Discount Code
            VStack(spacing: 12) {
                Text("Rabattkod")
                    .font(.headline)
                    .foregroundColor(.gray)
                
                Text(reward.discountCode ?? "INGEN KOD")
                    .font(.system(size: 32, weight: .bold, design: .monospaced))
                    .foregroundColor(.black)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
            }
            
            Spacer()
            
            // Action Buttons
            VStack(spacing: 16) {
                Button(action: {
                    // Open website
                    if let url = URL(string: "https://example.com") {
                        UIApplication.shared.open(url)
                    }
                }) {
                    Text("BESÖK HEMSIDA")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .cornerRadius(12)
                }
                
                Button(action: {
                    dismiss()
                }) {
                    Text("INTE NU")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                }
            }
            .padding(.bottom, 30)
        }
        .padding()
        .background(Color.white)
    }
}

struct SuccessView_Previews: PreviewProvider {
    static var previews: some View {
        SuccessView(
            reward: Reward(
                title: "PLIKT GOLF",
                description: "20% rabatt på alla golfklubbor",
                companyDescription: "PLIKT GOLF är Sveriges ledande golfbutik med över 30 års erfarenhet av att leverera högkvalitativa golfprodukter till golfentusiaster över hela landet.",
                imageUrl: "1",
                logoUrl: "1",
                category: "Golf",
                discountCode: "PLIKT20"
            )
        )
    }
}