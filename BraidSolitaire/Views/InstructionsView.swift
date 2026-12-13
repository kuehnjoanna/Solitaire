//
//  InstructionsView.swift
//  BraidSolitaire
//
//  Created by Joanna Kühn on 16.11.24.
//

import SwiftUI
import AVKit

/// Parts of the game board that a tutorial step can point at.
enum BoardArea: Hashable {
    case piles, braid, braidBottom, sides, helpers, deck, buttons
}

/// What a tutorial page shows above / next to its text.
enum StepIllustration {
    case board(highlight: Set<BoardArea>)
    case sequence
    case video
}

struct TutorialStep: Identifiable {
    let id: Int
    let title: String
    let text: String
    let illustration: StepIllustration
}

struct InstructionsView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var currentPage = 0

    private let steps: [TutorialStep] = [
        TutorialStep(id: 0,
                     title: "Goal",
                     text: "Fill all 8 piles on the left. Each pile is one suit with 13 cards.",
                     illustration: .board(highlight: [.piles])),
        TutorialStep(id: 1,
                     title: "Starting card",
                     text: "The first card on the left sets the starting rank for this game. Every pile starts with that rank, and the faded cards show you which one it is.",
                     illustration: .board(highlight: [.piles])),
        TutorialStep(id: 2,
                     title: "Build up",
                     text: "Piles go up by one in the same suit. After King comes Ace again.",
                     illustration: .sequence),
        TutorialStep(id: 3,
                     title: "Just tap",
                     text: "Tap a card and it jumps onto a pile if it fits. You can play the bottom card of the braid, the 4 cards next to it, the 8 cards on the right, and the top card of the deck.",
                     illustration: .board(highlight: [.braidBottom, .sides, .helpers, .deck])),
        TutorialStep(id: 4,
                     title: "Fill the gaps",
                     text: "A gap next to the braid refills from the braid by itself. Fill gaps on the right by tapping the deck's top card. Once the braid is empty, deck cards can fill gaps next to it too.",
                     illustration: .board(highlight: [.braid, .sides, .helpers])),
        TutorialStep(id: 5,
                     title: "Deck and buttons",
                     text: "Tap the deck to turn over a card. When it's empty, tap it again to go through it once more. You get 3 redeals, and the counter shows how many are left. The round buttons undo a move, restart this deal, or start a new game.",
                     illustration: .board(highlight: [.deck, .buttons])),
        TutorialStep(id: 6,
                     title: "See it in action",
                     text: "Here is a short game. Ready? Let's play!",
                     illustration: .video)
    ]

    private var isLastPage: Bool { currentPage == steps.count - 1 }

    /// Keeps the scroll position and the current page in step, both ways.
    private var scrolledPage: Binding<Int?> {
        Binding(get: { currentPage },
                set: { if let page = $0 { currentPage = page } })
    }

    var body: some View {
        VStack(spacing: 8) {
            // The whole page (picture + text) swipes together.
            // A paging ScrollView, because a paged TabView ignored Back and Next.
            ScrollView(.horizontal) {
                HStack(spacing: 0) {
                    ForEach(steps) { step in
                        TutorialPageView(step: step,
                                         stepNumber: step.id + 1,
                                         totalSteps: steps.count,
                                         isVisible: currentPage == step.id)
                            .containerRelativeFrame(.horizontal)
                            .frame(maxHeight: .infinity)
                            .id(step.id)
                    }
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .scrollIndicators(.hidden)
            .scrollPosition(id: scrolledPage)

            HStack {
                Button {
                    withAnimation { currentPage -= 1 }
                } label: {
                    Label("Back", systemImage: "chevron.left")
                        .labelStyle(.titleAndIcon)
                        .frame(minWidth: 90)
                }
                .opacity(currentPage == 0 ? 0 : 1)
                .disabled(currentPage == 0)

                Spacer()

                PageDotsView(count: steps.count, current: currentPage)

                Spacer()

                Button {
                    if isLastPage {
                        dismiss()
                    } else {
                        withAnimation { currentPage += 1 }
                    }
                } label: {
                    HStack(spacing: 4) {
                        Text(isLastPage ? "Let's play" : "Next")
                        if !isLastPage { Image(systemName: "chevron.right") }
                    }
                    .frame(minWidth: 90)
                }
            }
            .font(.system(size: 17, weight: .semibold, design: .rounded))
            .foregroundStyle(.white)
            .buttonStyle(.plain)
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
        }
        .padding(.top, 8)
        .frame(width: UIScreen.main.bounds.width * 0.78, height: UIScreen.main.bounds.height * 0.82)
        .background(ModalWindowView())
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .background { BackgroundView() }
    }
}

// MARK: - One page

struct TutorialPageView: View {
    let step: TutorialStep
    let stepNumber: Int
    let totalSteps: Int
    let isVisible: Bool

    var body: some View {
        HStack(spacing: 24) {
            illustration
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(alignment: .leading, spacing: 10) {
                Text("Step \(stepNumber) of \(totalSteps)")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
                Text(step.title)
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                Text(step.text)
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundStyle(.white)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 8)
        // Makes the whole page area grab the swipe, not just the text.
        .contentShape(Rectangle())
    }

    @ViewBuilder
    private var illustration: some View {
        switch step.illustration {
        case .board(let highlight):
            MiniBoardView(highlight: highlight)
        case .sequence:
            SuitSequenceView()
        case .video:
            TutorialVideoView(isVisible: isVisible)
        }
    }
}

// MARK: - Page dots

struct PageDotsView: View {
    let count: Int
    let current: Int

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<count, id: \.self) { index in
                Capsule()
                    .fill(index == current ? Color.white : Color.white.opacity(0.35))
                    .frame(width: index == current ? 22 : 8, height: 8)
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: current)
    }
}

// MARK: - Simplified game board with highlighted areas

struct MiniBoardView: View {
    let highlight: Set<BoardArea>

    private let cardW: CGFloat = 18
    private let cardH: CGFloat = 25

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            // Piles (2 x 4)
            grid(columns: 2, rows: 4, area: .piles)
            // Braid
            braid
            // 4 cards next to the braid
            grid(columns: 1, rows: 4, area: .sides)
            // 8 cards on the right (2 x 4)
            grid(columns: 2, rows: 4, area: .helpers)
            // Counter, buttons and deck
            VStack(spacing: 6) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(fill(.deck))
                    .overlay(Text("3").font(.system(size: 10, weight: .bold)).foregroundStyle(.black))
                    .frame(width: 22, height: 16)
                HStack(spacing: 3) {
                    ForEach(0..<3, id: \.self) { _ in
                        Circle().fill(fill(.buttons)).frame(width: 9, height: 9)
                    }
                }
                card(.deck)
                card(.deck)
            }
        }
        .padding(12)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.black.opacity(0.35)))
        .animation(.easeInOut, value: highlight)
    }

    private var braid: some View {
        ZStack(alignment: .top) {
            ForEach(0..<8, id: \.self) { index in
                let isBottom = index == 7
                let lit = highlight.contains(.braid) || (isBottom && highlight.contains(.braidBottom))
                RoundedRectangle(cornerRadius: 3)
                    .fill(lit ? Color.white : Color.white.opacity(0.2))
                    .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color.black.opacity(0.3), lineWidth: 0.5))
                    .frame(width: cardW, height: cardH)
                    .rotationEffect(.degrees(index % 2 == 0 ? 12 : -12))
                    .offset(x: index % 2 == 0 ? 4 : -4, y: CGFloat(index) * 10)
            }
        }
        .frame(width: cardW + 14, height: cardH + 75, alignment: .top)
    }

    private func grid(columns: Int, rows: Int, area: BoardArea) -> some View {
        VStack(spacing: 4) {
            ForEach(0..<rows, id: \.self) { _ in
                HStack(spacing: 4) {
                    ForEach(0..<columns, id: \.self) { _ in card(area) }
                }
            }
        }
    }

    private func card(_ area: BoardArea) -> some View {
        RoundedRectangle(cornerRadius: 3)
            .fill(fill(area))
            .frame(width: cardW, height: cardH)
    }

    private func fill(_ area: BoardArea) -> Color {
        highlight.contains(area) ? .white : .white.opacity(0.2)
    }
}

// MARK: - Example of a pile wrapping from King to Ace

struct SuitSequenceView: View {
    // Names must match the asset catalog exactly, including its odd capitals.
    private let cards = ["HeartFive", "HeartSix", "HeartSeven", "HeartQueen", "HeartKing", "HeartACE", "HeartTwo", "hEARTtHREE", "HeartFour"]

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: -22) {
                ForEach(Array(cards.enumerated()), id: \.offset) { _, name in
                    CardView(image: name)
                }
            }
            Text("5♥ 6♥ 7♥ … Q♥ K♥ A♥ 2♥ 3♥ 4♥")
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.85))
        }
    }
}

// MARK: - Looping demo video

struct TutorialVideoView: View {
    let isVisible: Bool

    @State private var player: AVQueuePlayer?
    @State private var looper: AVPlayerLooper?

    var body: some View {
        Group {
            if let player {
                CustomVideoPlayer(player: player)
                    .aspectRatio(16.0 / 9.0, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    // The video is only a picture; swipes go to the pages.
                    .allowsHitTesting(false)
            } else {
                RoundedRectangle(cornerRadius: 16).fill(Color.black.opacity(0.35))
            }
        }
        .onAppear(perform: setUp)
        .onChange(of: isVisible) { _, visible in
            visible ? player?.play() : player?.pause()
        }
        .onDisappear { player?.pause() }
    }

    private func setUp() {
        if player == nil,
           let url = Bundle.main.url(forResource: "Braid-Instructions", withExtension: "mp4") {
            let queuePlayer = AVQueuePlayer()
            queuePlayer.isMuted = true
            looper = AVPlayerLooper(player: queuePlayer, templateItem: AVPlayerItem(url: url))
            player = queuePlayer
        }
        if isVisible { player?.play() }
    }
}

#Preview {
    InstructionsView()
}
