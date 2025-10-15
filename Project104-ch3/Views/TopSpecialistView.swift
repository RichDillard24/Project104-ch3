//
//  TopSpecialistView.swift
//  Project104-ch3
//
//  Created by Richard Dillard on 10/13/25.
//

import SwiftUI

struct TopSpecialistView: View {
    var body: some View {
        VStack(spacing: 20){
            Image(systemName:"progress.indicator")
                .font(.largeTitle)
            
            Text("Top Specialists")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Under Construction...")
                .foregroundStyle(.gray)
            
        }
        .navigationTitle("Top Specialists")
        .navigationBarTitleDisplayMode(.inline)
        .padding()
    }
}

#Preview {
    TopSpecialistView()
}
