//
//  GameOverView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 02.12.24.
//

import SwiftUI

struct GameOverView: View {
    @Binding var isActive: Bool
    
    @Binding var name: String
    @State var errorMessage: String = ""
    let title: String
    let message: String
    let buttonTitle: String
    let action: () -> ()
    @State private var offset: CGFloat = 1000
    var body: some View {
        ZStack{
            Color.black
                .opacity(0.5)
                .onTapGesture {
                    close()
                }
            VStack {
                Text(title)
                    .font(.title2)
                    .bold()
                    .padding()
                
                Text(message)
                    .font(.body)
                
                VStack {
                    Text("What is your name?")
                        .font(.title)
                        .padding()
                    TextField("name", text: $name)
                        .padding(.horizontal, 60)
                        .padding(.vertical, 10)
                        .background(){
                            ModalWindowView()
                                //.padding()
                        }
                    Text(errorMessage)
                        .font(.subheadline)
                        .foregroundStyle(.red)
                }
                
                Button{
                    if name.isEmpty{
                        errorMessage = "Name can't be empty!"
                    } else {
                        action()
                    }
                } label: {
                  ButtonView(text: "Save Result")
                        
                }
            }
            .foregroundStyle(.white)
            .frame(width: UIScreen.main.bounds.width * 0.5)
         //   .fixedSize(horizontal: false, vertical: true)
          //  .fixedSize(horizontal: false, vertical: true)
            .padding()
            .background{
            ModalWindowView()
            }
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay {
                VStack {
                    HStack {
                        Spacer()
                        
                        Button {
                            close()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.title2)
                                .fontWeight(.medium)
                        }
                        .tint(.red)
                    }
                    Spacer()
                }
                .padding()
            }
            .shadow(radius: 20)
            .padding(30)
            .offset(x: 0, y: offset)
            .onAppear {
                withAnimation(.spring()) {
                    offset = 0
                }
            }
        }
        .ignoresSafeArea()
    }
    
    func close() {
        withAnimation(.spring){
            offset = 1000
            isActive = false
        }
    }
}

#Preview {
    GameOverView(isActive: .constant(true), name: .constant("sdkjnas"), errorMessage: "ndjskf", title: "jshadbj", message: "ndsjkfn", buttonTitle: "kdjsf", action: {})
}
