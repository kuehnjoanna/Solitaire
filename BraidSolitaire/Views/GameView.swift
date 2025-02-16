//
//  GameScreen.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 31.10.24.
//

import SwiftUI
import SwiftData
struct GameView: View {
    
    @EnvironmentObject var gameViewModel: GameViewModel
    @EnvironmentObject  var viewModel: ApiViewModel
    @Namespace var namespace
    @State var name: String = ""
    @State var errorMessage: String = ""
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss
    @State var isActive: Bool = false
    var body: some View {
        ZStack {
            HStack(alignment: .center, spacing: 4) {
                // Collections
                CollectionsView( namespace: namespace).environmentObject(gameViewModel).environmentObject(viewModel)
                // Braid
                BraidView( namespace: namespace).environmentObject(gameViewModel)
                // Corners
                CornersView(namespace: namespace).environmentObject(gameViewModel).environmentObject(viewModel)
                // Helpers
                HelpersView(namespace: namespace).environmentObject(gameViewModel).environmentObject(viewModel)
                // Open & Closed Decks with Control Buttons
                DeckView(namespace: namespace).environmentObject(gameViewModel).environmentObject(viewModel)
            
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 30)
        .background{
            BackgroundView()
        }
        .ignoresSafeArea()
        .onAppear(){
            gameViewModel.startGamesTimer()
        }
        .onDisappear(){
            gameViewModel.stopTimer()
        }
            
        //    if isActive {
               if gameViewModel.isActive {
                   
                   // new , better button ?
                   Button(action: {
                       withAnimation(){
                           gameViewModel.start()
                           gameViewModel.isItOver = false
                           gameViewModel.isActive = false
                       }
                   }, label: {
                       
                       Image(systemName: "text")
                           .font(.caption)
                           .padding()
                     //      .background(Color("BraidGreen"), in: RoundedRectangle(cornerRadius: 25))
                           .background(
                               ZStack{
                                   Color.black
                                   
                                   Circle()
                                       .foregroundColor(.gray)
                                       .blur(radius: 2)
                                       .offset(x: -2, y: -2)
                                   
                                   Circle()
                                       .fill(LinearGradient(gradient: Gradient(colors: [Color("BraidGreen"), Color("BraidGreen2")]), startPoint: .topLeading, endPoint: .bottomTrailing))
                                       .padding(2)
                                       .blur(radius: 2)
                               }
                                   .clipShape(Circle())
                                   .shadow(color: Color.black, radius: 2, x: 5, y: 5)
                                   .shadow(color: .gray, radius: 2, x:-3, y: -3)
                               
                           )
                         
                   })
                   .tint(.white)
                   
                   
                   GameOverView( name: $name, title: "you won!", message: "moves: \(gameViewModel.moves), time: \(gameViewModel.timeString(from: (gameViewModel.timePassed)))", buttonTitle: "Save"){
                       gameViewModel.stopTimer()
                            gameViewModel.saveResult(name: name)
                           gameViewModel.start()
                           gameViewModel.isItOver = false
                           gameViewModel.startGamesTimer()
                   }
                
            }
    }
        }
        
//    init(modelContext: ModelContext) {
//        let gameViewModel = GameViewModel(modelContext: modelContext)
//    }
    
    }





//#Preview {
//    GameView()
//}



