//
//  ContentView.swift
//  Project104-ch3
//
//  Created by Richard Dillard on 9/27/25.
//0

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        NavigationView{
            ZStack{
                Color.purple.opacity(0.9)
                    .ignoresSafeArea()
                
                VStack(){
                    
                    Image(systemName:"figure.walk.circle")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .foregroundColor(.purple)
                    
                    
                    Text("Goal Achieved!")
                        .font(.title2)
                    Text("10,000 steps!!")
                        .font(.title)
                    
                    
                    
                }//end of vstack
                .frame(width: 300, height: 300)
                .background(Color.white)
                .cornerRadius(20)
                .padding()
                
              
                VStack{
                    
                    Text("Back")
                        .foregroundColor(.white)
             Spacer()
                    HStack(spacing:20){
                        Text("Calories Burned: 500")
                            .padding(.bottom, 20)
                        
                        
                        Text("Calorie intake: 1000")
                    }
             Text("Share")
                 .foregroundColor(.white)
                 .font(.largeTitle)
                             }
                
            }//end of 1st Zstack
            

            
        }
            

    }
    
}
    
    #Preview {
        ContentView()
    }
