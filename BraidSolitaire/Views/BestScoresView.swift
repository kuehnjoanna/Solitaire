//
//  WelcomeView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 31.10.24.
//

import SwiftUI
import SwiftData

struct BestScoresView: View {

    @EnvironmentObject var gameViewModel: GameViewModel
     @EnvironmentObject  var viewModel: ApiViewModel
     @Namespace var namespace
    @State private var animationGradient = false
    @State private var name: String = ""
    @State private var name2: Bool = false
    @State private var isSheetPresented: Bool = false
    @State var currentResult: GameResults? = nil
    
    @Environment(\.dismiss) var dismiss

    var body: some View {
        
        if isSheetPresented {
            if gameViewModel.isSheetPresented {
     
            }
//                .onDisappear(){
//                    isSheetPresented = false
//                    gameViewModel.isSheetPresented = false
//                }
            
        
        } else {
        VStack(alignment: .center) {
            Text("Best Scores")
                .foregroundStyle(Color.gray)
                .font(.system(size: 50, weight: .medium, design: .rounded))
            if !gameViewModel.stats.isEmpty{
                // dump(gameViewModel.stats)
                
                VStack{
                    let sortedResults = gameViewModel.stats.sorted {
                        if $0.time != $1.time {
                            return $0.time < $1.time // Sort by fastest time first
                        } else {
                            return $0.moves < $1.moves // If time is the same, sort by least moves
                        }
                    }
                    ///
                    ///
                    ScrollView{
                        ForEach(0...10,  id: \.self){ index in
                            if index <
                                sortedResults.count {
                                HStack{
                                    Text("\(index + 1).")
                                        .font(.system(size: 30, weight: .medium, design: .rounded))
                                     //   .shadow(color: .gray, radius: 5, x:-3, y: -3)
                                        .foregroundStyle(.gray)

                                    VStack(alignment: .center, spacing: 10){
                                        // because this part is added later, we dont want to have an error in case name is empty
                                        
                                        HStack{
                                            Spacer()
                                            Text(sortedResults[index].name)
                                                .font(.system(size: 25, weight: .medium, design: .rounded))
                                                .foregroundStyle(.gray)

                                            Spacer()
                                        }
                                        
                                        HStack{
                                            Text(" Time: \(gameViewModel.timeString(from: sortedResults[index].time))")
                                                .font(.system(size: 30, weight: .medium, design: .rounded))
                                                .foregroundStyle(.gray)
                                            Spacer()
                                            Text("Moves: \(sortedResults[index].moves)")
                                                .font(.system(size: 30, weight: .medium, design: .rounded))
                                                .foregroundStyle(.gray)
                                        }
                                        .padding(.horizontal, 20)
                                    }
                                }
                                Rectangle()
                                    .frame(width: 600, height: 1)
                                    .foregroundColor(Color.black)
                            }
                            
                            
                            
                        }
                        .padding(.vertical, 10)
                        //
                    }
                    .padding(.vertical, 10)  // i am making sure scroll view doesn't go outside model view
                    
                }.padding(.horizontal, 80)
                    .background(
                        ModalWindowView()
                            .padding(.horizontal, 50)
                    )
                
            } else{
                ///////ADJUST!
                ContentUnavailableView(LocalizedStringKey("No Scores yet!"), systemImage: "play", description: Text("Play a game!"))
                    .foregroundStyle(Color.white)
            }
            
        }
        .background{
            BackgroundView()
        }
        .onAppear(){
            gameViewModel.fetchResults()
        }
    }
        
     }
    
}

//
//#Preview {
//   BestScoresView()
//}
