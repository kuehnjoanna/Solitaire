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
                VStack{
                GameOverView(isActive: $isSheetPresented, name: $name, title: "Update your name", message: "Write new name below", buttonTitle: "Save new Name"){
                    if currentResult != nil {
                        gameViewModel.updateResultsName(result: currentResult!, newName: name)
                        withAnimation(.easeOut){
                            isSheetPresented = false
                            gameViewModel.isSheetPresented = false
                        }
                        }
                }
            }
                .background{
                BackgroundView()
            }
//                .onDisappear(){
//                    isSheetPresented = false
//                    gameViewModel.isSheetPresented = false
//                }
            
        }
        } else {
        VStack(alignment: .center) {
            Text("Leaderboard")
                .foregroundStyle(.white)
                .font(.largeTitle)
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
                                        .font(.largeTitle)
                                    VStack(alignment: .center, spacing: 10){
                                        // because this part is added later, we dont want to have an error in case name is empty
                                        
                                        HStack{
                                            Spacer()
                                            Text(sortedResults[index].name)
                                            Spacer()
                                            Button("edit"){
                                                isSheetPresented = true
                                                currentResult = sortedResults[index]
                                                gameViewModel.isSheetPresented = true
                                                
                                                //    if gameViewModel.isSheetPresented {
                                                //                                                GameOverView(isActive: $isSheetPresented, name: $name, title: "What is your name?", message: "khjdabj", buttonTitle: "Save new Name"){
                                                //                                                gameViewModel.updateResultsName(result: sortedResults[index], newName: name)
                                                //                                                    gameViewModel.isSheetPresented = false
                                                //                                                }
                                                // }
                                            }
                                            Button("delete"){
                                                withAnimation(.easeOut){
                                                    withAnimation(.bouncy){
                                                        gameViewModel.deleteResult(result: sortedResults[index])
                                                        gameViewModel.fetchResults()
                                                    }
                                                }
                                            }
                                        }
                                        
                                        HStack{
                                            Text(" Time: \(gameViewModel.timeString(from: sortedResults[index].time))")
                                            Spacer()
                                            Text("Moves: \(sortedResults[index].moves)")
                                        }
                                        .padding(.horizontal, 80)
                                    }
                                }
                                //
                                //                            .alert("What is your name?", isPresented: $gameViewModel.isSheetPresented){
                                //                                VStack {
                                //                                    GameOverView(isActive: $isSheetPresented, name: $name, title: "What is your name?", message: "khjdabj", buttonTitle: "Save new Name"){
                                //                                        gameViewModel.updateResultsName(result: sortedResults[index], newName: name)
                                //                                    }
                                //////                                    Text("What is your name?")
                                //////                                        .font(.title)
                                //////                                        .padding()
                                ////                                    TextField("name", text: $name)
                                ////                                   // Text(errorMessage)
                                ////                                    HStack{
                                ////                                    Button(action: {
                                ////                                        if name.isEmpty{
                                ////                                     //       errorMessage = "Name can't be empty!"
                                ////                                        } else {
                                ////                                            gameViewModel.updateResultsName(result: sortedResults[index], newName: name)
                                ////                                         //
                                ////
                                ////                                        }
                                ////                                    }) {
                                ////                                        Text("Save")
                                ////                                            .padding()
                                ////                                            .background(Color.red)
                                ////                                            .foregroundColor(.white)
                                ////                                            .cornerRadius(10)
                                ////                                    }
                                ////
                                ////                                        Button("close"){
                                ////                                            dismiss()
                                ////                                        }
                                ////                                }
                                //                                }
                                //                            }
                                Rectangle()
                                    .frame(width: 600, height: 1)
                                    .foregroundColor(Color.black)
                            }
                            
                            
                            
                        }
                        .padding(.vertical, 10)
                        //
                    }
                    
                }.padding(.horizontal, 80)
                    .background(
                        ModalWindowView()
                            .padding(.horizontal, 50)
                    )
                    .onChange(of: gameViewModel.stats){
                        gameViewModel.fetchResults()
                    }
            } else{
                ///////ADJUST!
                ContentUnavailableView(LocalizedStringKey("No Scores yet!"), systemImage: "play", description: Text("Play a game!"))
                    .foregroundStyle(Color.white)
            }
            //            if isSheetPresented {
            //            if gameViewModel.isSheetPresented {
            //                GameOverView(isActive: $isSheetPresented, name: $name, title: "Update your name", message: "Write new name below", buttonTitle: "Save new Name"){
            //                    if currentResult != nil {
            //                        gameViewModel.updateResultsName(result: currentResult!, newName: name)
            //                    }
            //                }
            //            }
            //        }
            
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
