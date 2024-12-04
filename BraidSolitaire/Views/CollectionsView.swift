//
//  CollectionsView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 19.11.24.
//

import SwiftUI

struct CollectionsView: View {
    @EnvironmentObject  var gameViewModel: GameViewModel
    var namespace: Namespace.ID
    @EnvironmentObject  var viewModel: ApiViewModel
    
    let columns = [
        GridItem(.fixed(45)),
        GridItem(.fixed(45))
    ]
    
    @State private var isAnimating: Bool = false
    @State private var cardOffsets: [CGSize] = Array(repeating: .zero, count: 52)
    var body: some View {
        VStack {
            LazyVGrid(columns: columns, spacing: 4) {
                ForEach(SlotCode.collectionsFirst.rawValue...22, id: \.self) { index in
                    if !gameViewModel.slots[index].isEmpty {
                        ZStack{
                            ForEach(gameViewModel.slots[index].indices, id: \.self) { card in
                            RoundedRectangle(cornerRadius: 10)
                                .overlay(
                                    Image(gameViewModel.slots[index][card].picture)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 50, height: 70)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                    
                                )
                                .frame(width: 50, height: 70)
                                .matchedGeometryEffect(id: gameViewModel.slots[index][card].id, in: namespace)
                                .onTapGesture {
                                    print("id in the collections: \(gameViewModel.slots[index][card].id)")
                                    
                                }
                                //is animating ? x : y
                                .offset(
                                     cardOffsets[gameViewModel.slots[index][card].rank + index]
                                )
                                .animation(.easeInOut(duration: 4), value: cardOffsets[gameViewModel.slots[index][card].rank + index])
                        }
                        //.offset(isGameOver ? animationData : 0.0)
                        //
                    }
                    } else {
                        CardView(image: "\(gameViewModel.startingRank)")
                            .opacity(0.5)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }.onChange(of: gameViewModel.isItOver){
            if gameViewModel.isItOver{
                startStaggeredAnimation()
            } else {
            cardOffsets = Array(repeating: .zero, count: 52)
            }
        }
    }
    private func startStaggeredAnimation() {
        isAnimating = true
    
        
        for index in cardOffsets.indices {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.01) {
                withAnimation {
               //     cardOffsets[index].width += CGFloat(Int(arc4random()%200) - 100)
                    cardOffsets[index].width += CGFloat(Int(arc4random() % 200))
                    cardOffsets[index].height += CGFloat(Int(arc4random()%200) - 100)
                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.1) {
                        withAnimation {
                            cardOffsets[index].width += 820 // +
                          //  cardOffsets[index].height += 60
                        }
                    }
                
                
                
//                //        for index in cardOffsets.indices {
//                            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.1) {
//                                withAnimation {
//                                    cardOffsets[index].width += 20 // +
//                                    cardOffsets[index].height += 60
//                                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.1) {
//                                        withAnimation {
//                                            cardOffsets[index].width += 60
//                                            cardOffsets[index].height -= 80
//                                            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.1) {
//                                                withAnimation {
//                                                    cardOffsets[index].width += 80
//                                                    cardOffsets[index].height += 100
//                                                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.1) {
//                                                        withAnimation {
//                                                            cardOffsets[index].width += 120
//                                                          cardOffsets[index].height -= 120
//                                                          //  isAnimating = false
//                                                            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.01) {
//                                                                withAnimation {
//                                                                    cardOffsets[index].width += 140
//                                                                  cardOffsets[index].height += 140
//                                                                  //  isAnimating = false
//                                                                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.01) {
//                                                                        withAnimation {
//                                                                            cardOffsets[index].width += 180
//                                                                          cardOffsets[index].height -= 160
//                                                                          //  isAnimating = false
//                                                                            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.01) {
//                                                                                withAnimation {
//                                                                                    cardOffsets[index].width += 200
//                                                                                  cardOffsets[index].height += 180
//                                                                                  //  isAnimating = false
//                                                                                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.01) {
//                                                                                        withAnimation {
//                                                                                            cardOffsets[index].width += 660
//                                                                                          cardOffsets[index].height -= 260
//                                                                                           // isAnimating = false
//                                                                                        }//
//                                                                                    }//
//                                                                                }//
//                                                                            }//
//                                                                        }//
//                                                                    }//
//                                                                }//
//                                                            }//
//                                                        }//
//                                                    }//
//                                                }
//                                            }
//                                        }
//                                    }
//                                }
//                            }     //  }
                
                
                
            }
                isAnimating = false
            }
        }
                
                
    }
}
//
//#Preview {
//    CollectionsView()
//}
