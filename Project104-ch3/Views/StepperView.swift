//
//  StepperView.swift
//  Project104-ch3
//
//  Created by Richard Dillard on 10/8/25.
//

import SwiftUI

struct StepperView: View {
    var body: some View {
       ZStack{
           Color.purple
               .ignoresSafeArea()
               .opacity(0.9)
           
           VStack(spacing: 40){
               Text("Goal Achieved! \n Share with friends")
                   .multilineTextAlignment(.center)
                   .font(.system(size: 32, weight:.bold))
                   .foregroundStyle(.white.opacity(0.9))
               
               
               VStack(spacing:16) {
                   
                   HStack{
                       
                       Image("picture")
                           .resizable()
                           .scaledToFill()
                           .frame(width:40, height:40)
                           .clipShape(.circle)
                           .padding(.vertical)
                       
                       Text("John Doe")
                           .font(.system(size: 14, weight:.bold))
                          
                       Spacer()
                       
                       Image(systemName: "waveform.path.ecg")
                           .font(.system(size:24))
                           .foregroundStyle(Color.purple)
                       
                   }//end of hstack
                   .padding(.horizontal)
                   
                   ZStack{
                       Circle()
                           .stroke(lineWidth:12)
                           .foregroundStyle(Color.purple.opacity(0.5))
                           
                       Circle()
                           .trim(from:0, to:1)
                           .stroke(style: StrokeStyle(lineWidth:12, lineCap: .round))
                           .rotationEffect(.degrees(-90))
                           .foregroundStyle(Color.purple)
                           
                       VStack {
                           
                           Image(systemName:"figure.walk")
                               .font(.system(size:50))
                               .foregroundStyle(Color.gray)
                          
                           Text("8,000")
                           
                               .font(.system(size:32, weight:.bold))
                          
                           Text("Steps Today")
                               .font(.system(size:14))
                               .foregroundStyle(Color.gray)
                       }//end of steps
                       
                   }//end of 2nd ztack
                   .frame(width:200)
                   .padding()
                   HStack{
                       VStack{
                           
                           Text("1,300 cal")
                               .font(.system(size:16, weight: .bold))
                           Text("Cal burned")
                               .font(.system(size:14))
                               .foregroundStyle(Color.gray)
                       }
                       Spacer()
                       Divider()
                           .frame(height:40)
                           .background(Color.black)
                       Spacer()
                       
                       VStack{
                           
                           Text("8,000")
                               .font(.system(size:16, weight: .bold))
                           Text("Daily Goal")
                               .font(.system(size:14))
                               .foregroundStyle(Color.gray)
                       }
                   }
                   .padding()
                   
               }//end of 2nd vstack-progress card
                .background(.white)
                .cornerRadius(16)
                .shadow(radius:8)
                .padding(24)
               HStack{
                   VStack{
                       Text("Use our hashtag #momotaro on Instagram and x ")
                           .font(.system(size:14,weight: .bold))
                           .foregroundStyle(Color.white)
                       Button("Share your progress") {
                       }
                       .font(.system(size:20, weight: .bold))
                       .padding()
                       .frame(maxWidth: .infinity)
                       .background(Color.purple)
                       .foregroundColor(.white)
                       .cornerRadius(30)
                       .padding()
                       
                       Text("Not Now")
                           .font(.system(size:14,weight: .bold))
                           .foregroundStyle(Color.white)
                       }
                   }
                   
               
                
           }//end of vstack--Main containter
        }//end of ZStack
    }//end of Body
}//end of stepperView

#Preview {
    StepperView()
}
