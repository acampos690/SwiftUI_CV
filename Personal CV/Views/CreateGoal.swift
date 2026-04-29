import SwiftUI
import CoreData

struct CreateGoal: View {
    
    @Environment(\.dismiss) var dismiss
    @State var nameInput: String = ""
    @State var limitInput: String = ""
    
    let viewContext: NSManagedObjectContext
    
    var body: some View {
        VStack(spacing: 25) {
            
            // TITLE
            VStack(spacing: 8) {
                Text("Create New Goal")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Add a new personal development milestone to your roadmap.")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
            .padding(.top, 20)
            
            // CARD INPUTS
            VStack(spacing: 15) {
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Goal")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14, weight: .semibold))
                    
                    TextField("e.g. Learn Spring Boot deeply", text: $nameInput)
                        .padding()
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Deadline")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 14, weight: .semibold))
                    
                    TextField("e.g. 2026-12-31", text: $limitInput)
                        .padding()
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                }
            }
            .padding()
            .background(Color.white.opacity(0.05))
            .cornerRadius(16)
            
            Spacer()
            
            // BUTTON
            Button(action: {
                let newGoal = GoalEntry(context: viewContext)
                newGoal.goal = nameInput
                newGoal.limit = limitInput
                
                try? viewContext.save()
                dismiss()
                
            }) {
                Text("Add Goal")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                    .shadow(color: .blue.opacity(0.4), radius: 6, x: 0, y: 3)
            }
            .padding(.bottom, 10)
            
        }
        .padding()
        .background(Color(white: 0.18))
    }
}
