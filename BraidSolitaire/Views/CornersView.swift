//
//  CornersView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 19.11.24.
//

import SwiftUI

struct CornersView: View {
    @EnvironmentObject   var gameViewModel: GameViewModel
    var namespace: Namespace.ID
    @EnvironmentObject  var viewModel: ApiViewModel
   // @State private var cardsOpacity = 1.0
    var body: some View {
        VStack {            
            LazyVGrid(columns: [GridItem(.fixed(20))], spacing: 4) {
                ForEach(SlotCode.cornersFirst.rawValue...(SlotCode.braid.rawValue - 1), id: \.self) { index in
                    if !gameViewModel.slots[index].isEmpty {
                        CardView(image: gameViewModel.slots[index].last!.picture)
                            .opacity(gameViewModel.cardsOpacity)
                            .matchedGeometryEffect(id: gameViewModel.slots[index].last!.id, in: namespace)
                            .onTapGesture {
                                withAnimation(.easeIn) {
                                    print("cardtapped corners id\(gameViewModel.slots[index].last!.id)")
                                    gameViewModel.slotTapped(slotNum: index)
                                    gameViewModel.autoCollect()
                                }
                            }
                    } else {
                        EmptyCardView(opacity: 0.5, apiImage: viewModel.randomImage, apiImageURL: viewModel.randomImage?.largeImageURL)
                            .opacity(gameViewModel.cardsOpacity)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }

            }
        }.onChange(of: gameViewModel.isItOver){
            if gameViewModel.isItOver{
                withAnimation{
                    //cardsOpacity = 0.0
                }
            }
        }
    }
}
//
//#Preview {
//    CornersView()
//}
