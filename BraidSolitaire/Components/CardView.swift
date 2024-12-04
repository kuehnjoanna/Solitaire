//
//  CardView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 19.11.24.
//

import SwiftUI

struct CardView: View {
var image: String
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .overlay(
                        Image(image)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 50, height: 70)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
            )
            .frame(width: 50, height: 70)    }
}

#Preview {
    CardView(image: "cardBackground")
}
