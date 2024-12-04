//
//  ControlsButtonView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 19.11.24.
//

import SwiftUI

struct ControlButtonsView: View {
    @EnvironmentObject    var gameViewModel: GameViewModel
    
    var body: some View {
        HStack(spacing: 10) {
           RoundButtonView(action: {
               withAnimation(){
                   gameViewModel.undoAll()
                   
                   gameViewModel.isItOver = false
               }
           }, text: "arrow.clockwise")
           
           RoundButtonView(action: {
               withAnimation(){
                   gameViewModel.start()
                   gameViewModel.isItOver = false
               }
           }, text: "plus.circle")
           RoundButtonView(action: {
               withAnimation(){
                   gameViewModel.unmove()
               }
           }, text: "arrow.uturn.backward")

        }
    }
}

//
//#Preview {
//    ControlButtonsView(gameViewModel: GameViewModel())
//}
