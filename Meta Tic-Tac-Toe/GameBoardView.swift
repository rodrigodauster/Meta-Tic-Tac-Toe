//
//  GameBoardView.swift
//  Meta Tic-Tac-Toe
//
//  Created by Rodrigo Dauster on 27/02/2026.
//

import SwiftUI

struct GameBoardView: View {
    @Bindable var game: GameModel
    
    var body: some View {
        VStack(spacing: 0) {
            ForEach(0..<3) { row in
                HStack(spacing: 0) {
                    ForEach(0..<3) { col in
                        let boardIndex = row * 3 + col
                        SmallBoardView(
                            boardIndex: boardIndex,
                            cells: game.boards[boardIndex],
                            boardState: game.boardStates[boardIndex],
                            isActive: game.isBoardActive(boardIndex),
                            currentPlayer: game.currentPlayer,
                            onCellTap: { cellIndex in
                                handleCellTap(boardIndex: boardIndex, cellIndex: cellIndex)
                            }
                        )
                        
                        if col < 2 {
                            Divider()
                                .frame(width: 2)
                                .background(Color.black)
                        }
                    }
                }
                
                if row < 2 {
                    Divider()
                        .frame(height: 2)
                        .background(Color.black)
                }
            }
        }
        .aspectRatio(1.0, contentMode: .fit)
        .padding(20)
        .background(Color.white)
    }
    
    private func handleCellTap(boardIndex: Int, cellIndex: Int) {
        if game.isValidMove(boardIndex: boardIndex, cellIndex: cellIndex) {
            // Valid move - provide haptic feedback
            let impactFeedback = UIImpactFeedbackGenerator(style: .light)
            impactFeedback.impactOccurred()
            
            game.makeMove(boardIndex: boardIndex, cellIndex: cellIndex)
        } else {
            // Invalid move - provide error feedback
            let notificationFeedback = UINotificationFeedbackGenerator()
            notificationFeedback.notificationOccurred(.error)
        }
    }
}
