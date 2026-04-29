import SwiftUI

struct Certifications: View {
    
    let imgArray = [["img2", "img3", "img4"]]
    
    var body: some View {
        VStack{
            ScrollView{
                
                HStack{
                    Text("Certifications")
                        .foregroundColor(Color.white)
                        .font(.system(size: 35, weight: .bold))
                    Spacer()
                }
                
                Text("After completing two advanced courses on Hyperskill in collaboration with JetBrains Academy, I have developed more than 13 hands-on Java projects focused on Object-Oriented Programming. I have also solved over 600 exercises and topics covering backend development practices, frontend desktop applications using the Swing framework, and strengthened my knowledge of Spring Framework and Spring Security. All projects are available in my GitHub portfolio.")
                    .foregroundColor(Color.white)
                    .font(.system(size: 14, weight: .regular))
                    .padding(.top, 20)

                HStack{
                    Text("Technical Skills Acquired")
                        .foregroundColor(Color.white)
                        .font(.system(size: 20, weight: .bold))
                    
                    Spacer()
                }
                .padding()

                Group{
                    HStack{
                        Text("► Object-Oriented Programming (OOP)")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Data Structures and Design Patterns")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Clean Code Practices")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Python Programming Language")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Java Programming Language")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Spring Framework, Spring Boot & Spring Security")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Version Control Systems: Git & GitHub")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                    
                    HStack{
                        Text("► Swing Framework (Java Desktop GUI)")
                            .foregroundColor(Color.white)
                        Spacer()
                    }
                }
                
                DisclosureGroup{
                    Group{
                        HStack{
                            Link("REST API Development with Java and Spring", destination: URL(string: "https://www.codecademy.com/profiles/ngal95/certificates/60f1edf0ac9368001c6025c4")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Spring Boot Technical Assessment", destination: URL(string: "https://www.testdome.com/certificates/1b3bf81368cd46ae9b836252bb742bcd")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Backend Security with Spring Security", destination: URL(string: "https://hyperskill.org/certificates/6769fa79-49e9-46d8-ba9a-5fe4247f6fd0.pdf")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Java Backend Development Project", destination: URL(string: "https://hyperskill.org/certificates/85cf605b-91a9-4c35-9fd8-83ba3b9d1a10.pdf")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Java & Spring Testing", destination: URL(string: "https://www.testdome.com/certificates/4950e8979b724e47928f1797aa35ac87")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Problem Solving & Algorithms", destination: URL(string: "https://www.hackerrank.com/certificates/d40ffcff7d1c")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Java Certification", destination: URL(string: "https://www.hackerrank.com/certificates/e54013a9830b")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Java Fundamentals Course", destination: URL(string: "https://www.codecademy.com/profiles/ngal95/certificates/d3f89367b558583e361640f778191345")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Git Version Control", destination: URL(string: "https://olympus1.mygreatlearning.com/course_certificate/TZRHUJHR")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                        
                        HStack{
                            Link("Python Certification", destination: URL(string: "https://www.hackerrank.com/certificates/iframe/a5dd21aa5511")!)
                                .foregroundColor(Color.white)
                            Spacer()
                        }
                    }
                } label: {
                    Text("Certifications (DAM Profile)")
                        .foregroundColor(Color.white)
                        .font(.system(size: 20, weight: .bold))
                }
                
                HStack{
                    ForEach(imgArray[0], id: \.self) { img in
                        Image(img)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 120, height: 80)
                    }
                }
                .padding(.top, 30)
            }
        }
        .padding()
        .background(Color(white: 0.18))
    }
}

struct Certifications_Previews: PreviewProvider {
    static var previews: some View {
        Certifications()
    }
}
