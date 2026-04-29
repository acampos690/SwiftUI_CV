//
//  Projects.swift
//  Personal CV
//
//  Created by Nikos Galinos on 13/5/23.
//

import SwiftUI

struct Projects: View {
    var body: some View {
        VStack{
            ScrollView{
                HStack{
                    Text("Projects & Experience in Multiplatform Application Development")
                        .foregroundColor(Color.white)
                        .font(.system(size: 30, weight: .bold))
                    
                    Spacer()
                }.padding()
                
                HStack{
                    Text("Here you can find a selection of projects developed during my training in Multiplatform Application Development (DAM). These projects reflect my experience in building mobile applications and games using object-oriented programming, user interface design, and interactive systems.")
                        .foregroundColor(Color.white)
                        .font(.system(size: 14, weight: .regular))
                    
                    Spacer()
                }.padding(.bottom,20)
                
                Group{
                    
                    //1
                    DisclosureGroup{
                        Text("Android calculator application focused on user interface design and event handling. Implements basic arithmetic operations following object-oriented programming principles.")
                            .foregroundColor(Color.white)
                            .font(.system(size: 14, weight: .regular))
                    } label : {
                        Text("1️⃣ Android Calculator App")
                            .foregroundColor(Color.white)
                            .font(.system(size: 20, weight: .bold))
                            .padding()
                    }
                    
                    //2
                    DisclosureGroup{
                        Text("Android application designed to visualize and manage local database data. Displays structured information in a user-friendly interface, applying data handling and UI design concepts.")
                            .foregroundColor(Color.white)
                            .font(.system(size: 14, weight: .regular))
                    } label : {
                        Text("2️⃣ Android Database Viewer")
                            .foregroundColor(Color.white)
                            .font(.system(size: 20, weight: .bold))
                            .padding()
                    }
                    
                    //3
                    DisclosureGroup{
                        Text("Development of a Flappy Bird-style 2D game, implementing game physics, collision detection, and scoring system. Focused on gameplay mechanics and user interaction.")
                            .foregroundColor(Color.white)
                            .font(.system(size: 14, weight: .regular))
                    } label : {
                        Text("3️⃣ Flappy Bird Clone (2D Game)")
                            .foregroundColor(Color.white)
                            .font(.system(size: 20, weight: .bold))
                            .padding()
                    }
                    
                    //4
                    DisclosureGroup{
                        Text("3D application rendering a sphere with real-time interaction. Focused on graphics programming, transformations, and basic 3D development concepts.")
                            .foregroundColor(Color.white)
                            .font(.system(size: 14, weight: .regular))
                    } label : {
                        Text("4️⃣ Sphere 3D Application")
                            .foregroundColor(Color.white)
                            .font(.system(size: 20, weight: .bold))
                            .padding()
                    }
                    
                    //5
                    DisclosureGroup{
                        Text("2D arcade-style game featuring UFO movement and interaction mechanics. Includes animations, collision detection, and event-driven programming.")
                            .foregroundColor(Color.white)
                            .font(.system(size: 14, weight: .regular))
                    } label : {
                        Text("5️⃣ UFO 2D Game")
                            .foregroundColor(Color.white)
                            .font(.system(size: 20, weight: .bold))
                            .padding()
                    }
                    
                    //6
                    DisclosureGroup{
                        Text("Final project consisting of a complete video game developed from scratch. Combines game logic, user interface, animations, and structured architecture, showcasing the skills acquired during DAM.")
                            .foregroundColor(Color.white)
                            .font(.system(size: 14, weight: .regular))
                    } label : {
                        Text("6️⃣ Final Project: Video Game Development")
                            .foregroundColor(Color.white)
                            .font(.system(size: 20, weight: .bold))
                            .padding()
                    }
                }
                
                Spacer()
            }
            .padding()
            .background(Color(white: 0.18))
        }
    }
}

struct Projects_Previews: PreviewProvider {
    static var previews: some View {
        Projects()
    }
}
