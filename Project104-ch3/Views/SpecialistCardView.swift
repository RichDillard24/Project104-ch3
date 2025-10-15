//
//  SpecialistCardView.swift
//  Project104-ch3
//
//  Created by Richard Dillard on 10/13/25.
//

import SwiftUI

struct SpecialistCardView: View {
    /*let name: String
    let specialty: String
    let salaryRange: String
    let rating: Double
    let image: String
     */
    
    var body: some View {
        HStack(){
            Image("picture")
                .resizable()
                .scaledToFill()
                .frame(width:40, height:40)
                .clipShape(.circle)
                .padding()

            VStack(){
                Text("Name")
                    .font(.headline)
                    .foregroundStyle(.background1)
                
                Text("Hair")
                    .font(.caption)
                Text("$100 - $150")
                    .font(.caption)
                    .fontWeight(.bold)
            }
            
            Spacer()
            VStack{
                HStack(){
                    
                    Image(systemName:"star.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(Color.yellow)
                    Text("4.5")
                        .padding(.horizontal)
                }
                Text("Book")
                    .font(.headline)
                    .foregroundStyle(.surface)
                    .frame(maxWidth: 60 ,maxHeight: 30)
                    .background(Color.background1)
            }
         
        }
        .background(Color.surface)
        .cornerRadius(10)
        .shadow(radius:8)
        .frame(maxWidth:.infinity,maxHeight: .infinity)
        .padding(.horizontal)
    }
}

#Preview {
    SpecialistCardView()
}
