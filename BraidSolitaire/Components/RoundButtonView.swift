//
//  RoundButtonvIEW.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 03.12.24.
//

import SwiftUI

struct RoundButtonView: View {
    var action: () -> Void
    var text: String
    var body: some View {
        Button(action: action, label: {
            
            Image(systemName: text)
                .font(.caption)
                .padding()
          //      .background(Color("BraidGreen"), in: RoundedRectangle(cornerRadius: 25))
                .background(
                    ZStack{
                        Color.black
                        
                        Circle()
                            .foregroundColor(.gray)
                            .blur(radius: 4)
                            .offset(x: -8, y: -8)
                        
                        Circle()
                            .fill(LinearGradient(gradient: Gradient(colors: [Color("BraidGreen"), Color("BraidGreen2")]), startPoint: .topLeading, endPoint: .bottomTrailing))
                            .padding(2)
                            .blur(radius: 2)
                    }
                        .clipShape(Circle())
                        .shadow(color: Color.black, radius: 10, x: 5, y: 5)
                        .shadow(color: .gray, radius: 5, x:-5, y: -5)
                    
                )
              
        })
        .tint(.white)
    }
}

#Preview {
    RoundButtonView(action: {}, text: "house")
}
