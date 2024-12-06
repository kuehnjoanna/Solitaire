//
//  InstructionsView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 16.11.24.
//

import SwiftUI
import AVKit
struct DataModel: Identifiable {
    var id = UUID()
    var icon: String
    var title: String
    var details: String
    var tag: Int
}
struct InstructionsView: View {

    let cardData = [
    DataModel(icon: "paintbrush.fill", title: "Solitaire", details: "Collect all cards in ascending order starting rank on left. ", tag: 0),
    DataModel(icon: "scribble", title: "Sketch", details: "Braid is blocked by column next to it.", tag: 1),
    DataModel(icon: "scribble", title: "Braid", details: "You can fill helpers from your deck.", tag: 2),
    DataModel(icon: "scribble", title: "Braid", details: "You have 3 redeals.", tag: 3)]
    @State var currentPage = 0
    @State var previousPage = 0
    @State var width: CGFloat = 16
    @State var start = false
    @State var iconAnimation = false
    @State var navigateToHome = false
    
    @State var animationGradient = false
    @State private var player: AVPlayer? = {
        if let bundle = Bundle.main.path(forResource: "Braid-Instructions", ofType: "mp4"){
            return .init(url: URL(filePath: bundle))
        }
        return nil
    }()
    
    var body: some View {
        VStack{
        VStack{
            ZStack{
                if let player {
                    CustomVideoPlayer(player: player)
                        .ignoresSafeArea()
                        .onAppear { 
                            setupPlayer()
                            player.play() }
                        .onDisappear { player.pause() }
                        .frame(width: UIScreen.main.bounds.width * 0.6, height: UIScreen.main.bounds.height
                               * 0.62)
                        .clipShape(RoundedRectangle(cornerRadius: 35))
                        .tag(0)
                }
              
            }  .frame(width: UIScreen.main.bounds.width * 0.6, height: UIScreen.main.bounds.height
                      * 0.62)
            
            .padding(.top, 4)
            
//Text("hkbdkfgbsjkd")
            // tabview
            TabView(selection: $currentPage, content: {
                ForEach(cardData) { items in
                    Text(items.details)
                        .font(.system(size: 20, weight: .medium, design: .rounded))
                        .foregroundStyle(.white)
                        .tag(items.tag)
                    
                }
            })
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .onChange(of: currentPage){oldValue, newValue in
                handlePageChange(from: oldValue, to: newValue)
            }
            //
            
            CustomStepsView(currentPage: $currentPage, numberOfCircles: cardData.count, circleSize: circleSize, width: $width)
            
        }
      //  .padding()
        //   .frame(width: 350, height: 500)
        .frame(width: UIScreen.main.bounds.width * 0.7, height: UIScreen.main.bounds.height * 0.8)
        .background(//.gray, in: .rect(cornerRadius: 20))
            ModalWindowView()
        )
    
        //    .tag(vm.tag)
    }  .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .background{
        BackgroundView()
    }
    }
    
    func handlePageChange(from oldValue: Int, to newValue: Int){
        updateWidth(newValue)
        previousPage = newValue
    }
    
    func updateWidth(_ newPage: Int){
        withAnimation(.spring(response: 0.5, dampingFraction: 0.5)){
            if newPage == 0{
                start = false
            }
            if newPage > previousPage{
                start = true
                width += 30
            }else{
                width -= 30
            }
        }
        
    }
    
    func circleSize(for index: Int, total: Int) -> CGFloat{
        let minCircleSize: CGFloat = 5
        if index < total / 2 {
            return minCircleSize + CGFloat(index)
        } else {
            return minCircleSize + CGFloat(total - index - 1)
        }
    }
    private func setupPlayer() {
          // Initialize your player (use a local or remote video URL)
          if player == nil {
              if let url = Bundle.main.url(forResource: "example", withExtension: "mp4") {
                  player = AVPlayer(url: url)
              }
          }

          // Add observer to restart playback when it ends
          NotificationCenter.default.addObserver(
              forName: .AVPlayerItemDidPlayToEndTime,
              object: player?.currentItem,
              queue: .main
          ) { _ in
              player?.seek(to: .zero)
              player?.play()
          }
      }
}

#Preview {
    InstructionsView()
}
struct CustomStepsView: View {
    @Binding var currentPage: Int
    let numberOfCircles: Int
    let circleSize: (Int, Int) -> CGFloat
    @Binding var width: CGFloat
    var body: some View {
        HStack(spacing: 0){
            ForEach(0..<numberOfCircles, id: \.self){ index in
                    Circle()
                    .fill(index <= currentPage ? .white : .black)
                    .frame(width: circleSize(index, numberOfCircles), height: circleSize(index, numberOfCircles))
                    .frame(width: 30)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 30)
                .frame(width: width + 5, height: 20)
                .offset(x: 4)
                .foregroundStyle(Color("BraidGreen")), alignment: .leading
        )
        .padding(.bottom, 10)
    }
}


struct BackButton: View {
    @Binding var show: Bool
    var back: () -> Void
    var body: some View{
        Button(action: {back()}, label: {
            
            Image(systemName: "chevron.left")
                .font(.title2)
                .frame(width: show ? 60 : 0, height: 55)
                .background(.thinMaterial, in: Circle())
        })
        .tint(.primary)
    }
}

struct ContinueButton: View {
    @Binding var isLastPage: Bool
    var start: () -> Void
    var body: some View{
        Text(isLastPage ? "Finish" : "Continue")
            .font(.title2)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(.blue, in: Capsule())
            .onTapGesture {
                start()
            }
    }
}
//struct CustomSteps: View {
//    @Binding var isLastPage: Bool
//    @Binding var start: Bool
//    var goBack: () -> Void
//    var next: () -> Void
//    var body: some View {
//        HStack(spacing: start ? 10 : 0){
//            BackButton(show: $start, back: {goBack()})
//            ContinueButton(isLastPage: $isLastPage, start: { next()})
//        }
//        .clipShape(Capsule())
//        .padding(.horizontal, 5)
//
//
//    }
//}
struct CustomStepsCardView: View {
    var vm: DataModel
    var body: some View {
        VStack{
            ZStack{
                Circle().trim(from: 0, to: 0.95)
                    .stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
                    .frame(width: 120, height: 120)
                    .rotationEffect(.degrees(-20))
                Image(systemName: vm.icon)
                    .font(.system(size: 70))
            }
            Text(vm.title).font(.title.bold())
            Text(vm.details)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .padding(.top)
        }
        .padding()
     //   .frame(width: 350, height: 500)
        .frame(width: UIScreen.main.bounds.width * 0.8, height: UIScreen.main.bounds.height * 0.7)
        .background(//.gray, in: .rect(cornerRadius: 20))
     ModalWindowView()
        )
        .tag(vm.tag)
    }
}
