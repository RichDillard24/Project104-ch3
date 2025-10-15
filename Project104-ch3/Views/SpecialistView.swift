//
//  SpecialistView.swift
//  Project104-ch3
//
//  Created by Richard Dillard on 10/13/25.
//

import SwiftUI

struct SpecialistView: View {
    
    let specialists: [Specialist] = [
        Specialist(name: "Lindsey", specialty: "hair", salaryRange:"$100 - $300", rating: 5.0, image: "person.fill"),
        Specialist(name: "John", specialty: "nails", salaryRange:"$50 - $200", rating: 4.5, image: "person.fill"),
        Specialist(name: "Mary", specialty: "makeup", salaryRange:"$150 - $500", rating: 4.0, image: "person.fill"),
    ]
    
    var body: some View {
    NavigationStack {
        ZStack{
            Color.background1
                .ignoresSafeArea()
            
            VStack(spacing: 50){
                
                //MARK: -Title and search box
                VStack(spacing: 30){
                    Text("Find Your \nTop Specialist!")
                        .font(.title)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.white)
                        .fontWeight(.bold)
                    
                    TextField("Search", text: .constant(""))
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        
                }//end of 2nd vstack
                .padding(.horizontal, 30)
                //MARK: - END: VStack Title and search box
                
                //MARK: -Catigories and top Specialist
                VStack(spacing:35){
                    
                    //Categories
                    VStack(spacing:20){
                        
                        HStack{
                            Text("Categories")
                                .font(.title2)
                                .fontWeight(.bold)
                            Spacer()
                        
                            NavigationLink(destination: TopSpecialistView()){
                                Text("See all")
                                    .foregroundStyle(Color.background1)
                                    .font(.headline)
                            }
                        }
                        .padding()
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack(spacing:30){
                                CategoryCardView(icon:"hand.raised", title: "Nails")
                                
                                CategoryCardView(icon:"eye", title:"Lashes")
                                
                                CategoryCardView(icon:"wind", title:"Hair")
                                
                                CategoryCardView(icon:"hands.and.sparkles", title: "Massage")
                                
                                CategoryCardView(icon:"face.smiling", title: "Facial")
                                
                            }//end of hstack scroll
                        }//end of scrollView
                        .padding(.horizontal)
                    }//end of cat vstack
                    VStack(alignment: .leading, spacing: 30){
                        Text("Top Specialists")
                            .font(.title2)
                            .fontWeight(.bold)
            
                        ScrollView{
                            VStack(spacing:25){
                                SpecialistCardView()
                                SpecialistCardView()
                                SpecialistCardView()
                                SpecialistCardView()
                                SpecialistCardView()
                                SpecialistCardView()                            }
                        }
                    }
                }//End of categories and top vstack
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.surface)
                }//end of  main vstack
            }//end of zstack
        }//end of nav stack
    }//end of body
}//end of main

#Preview {
    SpecialistView()
}
