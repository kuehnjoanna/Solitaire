//
//  DeckView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 19.11.24.
//

import SwiftUI

struct DeckView: View {
    @EnvironmentObject var gameViewModel: GameViewModel
    @EnvironmentObject  var viewModel: ApiViewModel
    var namespace: Namespace.ID
    @State private var isAnimating: Bool = false
    @State private var cardOffsets: [CGSize] = Array(repeating: .zero, count: 52)
    
  //  @State private var cardsOpacity = 1.0
    var body: some View {
        VStack {
            HStack {
                // Display minutes and seconds
                
                Text(gameViewModel.timeString(from: (gameViewModel.timePassed)))
                    .frame(width: 100)
                    .font(.system(size: 30, weight: .medium, design: .rounded))
                    .padding()
                    .foregroundStyle(.white)
                    .background{
                        BackgroundView()
                            .overlay{
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 4)
                            }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Text("\(gameViewModel.redeals)")
                    .font(.system(size: 30, weight: .medium, design: .rounded))
                    .padding()
                    .foregroundStyle(.white)
                    .background{
                        BackgroundView()
                            .overlay{
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray, lineWidth: 4)
                            }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            ControlButtonsView().environmentObject(gameViewModel)
                .padding(5)
            //
            HStack(spacing: 40){
                VStack{
                    // Open Deck
                    ZStack {
                        if gameViewModel.slots[SlotCode.openDeck.rawValue].isEmpty {
                            EmptyCardView(opacity: 0.5, apiImage: viewModel.randomImage, apiImageURL: viewModel.randomImage?.largeImageURL)
                                .opacity(gameViewModel.cardsOpacity)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } else {
                            ForEach(gameViewModel.slots[SlotCode.openDeck.rawValue]) { card in
                                CardView(image: card.picture)
                                    .opacity(gameViewModel.cardsOpacity)
                                    .matchedGeometryEffect(id: card.id, in: namespace)
                                    .onTapGesture {
                                        withAnimation(.easeInOut) {
                                            gameViewModel.slotTapped(slotNum: SlotCode.openDeck.rawValue)
                                            gameViewModel.autoCollect()
                                            print("open deck cardtapped \(card.id)")
                                        }
                                    }
                            }
                        }
                    }
                    
                    // Closed Deck
                    ZStack {
                        if gameViewModel.slots[SlotCode.closedDeck.rawValue].isEmpty {
                            EmptyCardView(opacity: 0.5, apiImage: viewModel.randomImage, apiImageURL: viewModel.randomImage?.largeImageURL)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .opacity(gameViewModel.cardsOpacity)
                                .onTapGesture {
                                    withAnimation(.easeInOut) {
                                        gameViewModel.slotTapped(slotNum: SlotCode.closedDeck.rawValue)
                                        gameViewModel.autoCollect()
                                        print("closed deck cardtapped")
                                    }
                                }
                        }else {
                        
                            
                            ForEach(gameViewModel.slots[SlotCode.closedDeck.rawValue]) { card in
                                EmptyCardView(opacity: 0.5, apiImage: viewModel.randomImage, apiImageURL: viewModel.randomImage?.largeImageURL)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .opacity(gameViewModel.cardsOpacity)
                                    .onTapGesture {
                                        withAnimation(.easeInOut) {
                                            gameViewModel.slotTapped(slotNum: SlotCode.closedDeck.rawValue)
                                            gameViewModel.autoCollect()
                                            print("closed deck cardtapped \(card.id)")
                                        }
                                    }
                                    .offset(
                                        cardOffsets[card.rank]
                                    )
                                    .animation(.easeInOut(duration: 4), value: cardOffsets[card.rank])
                            }
                       
                            //
                            
                            //
                            
                        }
                    }
                    
             
                    
                }
            }.onChange(of: gameViewModel.isItOver){
                if gameViewModel.isItOver{
                    withAnimation{
                       // cardsOpacity = 0.0
                    }
                }
            }
            //
        }
        // .frame(width: UIScreen.main.bounds.width * 0.2)
    }

}


//#Preview {
//    DeckView(gameViewModel: GameViewModel(), viewModel: ApiViewModel(), namespace: )
//}
