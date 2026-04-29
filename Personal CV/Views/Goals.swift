import SwiftUI

struct Goals: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: []) private var goalList: FetchedResults<GoalEntry>
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                
                // HEADER HERO
                VStack(alignment: .leading, spacing: 10) {
                    Text("My Development Goals")
                        .foregroundColor(.white)
                        .font(.system(size: 34, weight: .bold))
                    
                    Text("A collection of my learning objectives and professional milestones as a Multiplatform Application Developer (DAM). These goals guide my continuous growth in backend, mobile and software engineering.")
                        .foregroundColor(.white.opacity(0.75))
                        .font(.system(size: 15))
                        .lineSpacing(4)
                }
                .padding(.bottom, 10)
                
                // MOTIVATION CARD
                VStack(alignment: .leading, spacing: 8) {
                    Text("🚀 Focus & Growth")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Consistency beats intensity. Every goal here represents a step forward in my journey as a developer.")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                }
                .padding()
                .background(Color.white.opacity(0.06))
                .cornerRadius(14)
                
                // TITLE
                Text("Current Goals")
                    .foregroundColor(.white)
                    .font(.system(size: 20, weight: .bold))
                    .padding(.top, 5)
                
                // LIST OR EMPTY STATE
                if goalList.isEmpty {
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("No goals yet")
                            .foregroundColor(.white)
                            .font(.system(size: 16, weight: .semibold))
                        
                        Text("Here are some example goals you could add:")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.system(size: 14))
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("• Master Spring Boot architecture")
                            Text("• Build a full-stack mobile app in SwiftUI")
                            Text("• Improve system design skills")
                            Text("• Deploy a backend project to production")
                        }
                        .foregroundColor(.white.opacity(0.6))
                        .font(.system(size: 14))
                    }
                    .padding()
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(14)
                    
                } else {
                    
                    List {
                        ForEach(goalList) { goal in
                            
                            VStack(alignment: .leading, spacing: 10) {
                                
                                HStack {
                                    Image(systemName: "target")
                                        .foregroundColor(.blue)
                                    
                                    Text(goal.goal ?? "Unnamed goal")
                                        .foregroundColor(.white)
                                        .font(.system(size: 16, weight: .semibold))
                                    
                                    Spacer()
                                }
                                
                                HStack {
                                    Image(systemName: "calendar")
                                        .foregroundColor(.gray)
                                    
                                    Text("Deadline: \(goal.limit ?? "Not set")")
                                        .foregroundColor(.white.opacity(0.7))
                                        .font(.system(size: 14))
                                    
                                    Spacer()
                                }
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.white.opacity(0.08))
                            )
                            .listRowBackground(Color.clear)
                            .padding(.vertical, 5)
                        }
                        .onDelete { indexSet in
                            let goalsRemoved = indexSet.map { goalList[$0] }
                            goalsRemoved.forEach { goal in
                                viewContext.delete(goal)
                            }
                            
                            try? viewContext.save()
                        }
                    }
                    .scrollContentBackground(.hidden)
                }
                
                Spacer()
            }
            .padding()
            .background(Color(white: 0.18))
            .toolbar {
                ToolbarItem {
                    NavigationLink {
                        CreateGoal(viewContext: viewContext)
                    } label: {
                        Text("+ Add Goal")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                }
            }
        }
    }
}
