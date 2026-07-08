//
//  GameModel.swift
//  Meta Tic-Tac-Toe
//
//  Created by Rodrigo Dauster on 27/02/2026.
//

import Foundation
import SwiftUI

enum Player: String {
    case o = "O"
    case x = "X"
    
    var color: Color {
        switch self {
        case .o: return .blue
        case .x: return .red
        }
    }
    
    var next: Player {
        self == .o ? .x : .o
    }
}

enum CellState: Equatable {
    case empty
    case played(Player)
    
    var player: Player? {
        if case .played(let player) = self {
            return player
        }
        return nil
    }
}

enum BoardState: Equatable {
    case active
    case won(Player)
    case draw
    
    var isCompleted: Bool {
        switch self {
        case .active: return false
        case .won, .draw: return true
        }
    }
}

enum GameStatus: Equatable {
    case ongoing
    case won(Player)
    case draw
}

@Observable
class GameModel {
    // 9 small boards, each with 9 cells
    var boards: [[CellState]] = Array(repeating: Array(repeating: .empty, count: 9), count: 9)
    
    // State of each large board (won by O, won by X, draw, or active)
    var boardStates: [BoardState] = Array(repeating: .active, count: 9)
    
    // Current player
    var currentPlayer: Player = .o
    
    // Active board index (-1 means any available board)
    var activeBoardIndex: Int = -1
    
    // Overall game status
    var gameStatus: GameStatus = .ongoing
    
    // Last move message
    var lastMoveMessage: String = ""
    
    // Undo support - store last move state
    private var lastMove: (boardIndex: Int, cellIndex: Int, player: Player, previousBoardState: BoardState, previousActiveBoardIndex: Int, previousGameStatus: GameStatus)?
    
    var canUndo: Bool {
        lastMove != nil
    }
    
    init() {}
    
    // MARK: - Game Actions
    
    func makeMove(boardIndex: Int, cellIndex: Int) {
        // Validate move
        guard isValidMove(boardIndex: boardIndex, cellIndex: cellIndex) else {
            return
        }
        
        // Save state for undo
        lastMove = (
            boardIndex: boardIndex,
            cellIndex: cellIndex,
            player: currentPlayer,
            previousBoardState: boardStates[boardIndex],
            previousActiveBoardIndex: activeBoardIndex,
            previousGameStatus: gameStatus
        )
        
        // Place symbol
        boards[boardIndex][cellIndex] = .played(currentPlayer)
        
        // Check if small board is won
        checkSmallBoardWin(boardIndex: boardIndex)
        
        // Check if game is won
        checkGameWin()
        
        // If game is not over, update active board and switch player
        if gameStatus == .ongoing {
            updateActiveBoard(nextBoardIndex: cellIndex)
            currentPlayer = currentPlayer.next
        }
    }
    
    func undoLastMove() {
        guard let move = lastMove else { return }
        
        // Restore cell state
        boards[move.boardIndex][move.cellIndex] = .empty
        
        // Restore board state
        boardStates[move.boardIndex] = move.previousBoardState
        
        // Restore active board index
        activeBoardIndex = move.previousActiveBoardIndex
        
        // Restore game status
        gameStatus = move.previousGameStatus
        
        // Restore player
        currentPlayer = move.player
        
        // Clear undo
        lastMove = nil
    }
    
    func isValidMove(boardIndex: Int, cellIndex: Int) -> Bool {
        // Game must be ongoing
        guard gameStatus == .ongoing else { return false }
        
        // Board must not be completed
        guard !boardStates[boardIndex].isCompleted else { return false }
        
        // Cell must be empty
        guard boards[boardIndex][cellIndex] == .empty else { return false }
        
        // Must be in active board or any board is available
        guard activeBoardIndex == -1 || activeBoardIndex == boardIndex else { return false }
        
        return true
    }
    
    func isBoardActive(_ boardIndex: Int) -> Bool {
        guard gameStatus == .ongoing else { return false }
        guard !boardStates[boardIndex].isCompleted else { return false }
        return activeBoardIndex == -1 || activeBoardIndex == boardIndex
    }
    
    private func updateActiveBoard(nextBoardIndex: Int) {
        // Set next active board based on cell position
        if boardStates[nextBoardIndex].isCompleted {
            // If target board is completed, player can choose any available board
            activeBoardIndex = -1
        } else {
            activeBoardIndex = nextBoardIndex
        }
    }
    
    private func checkSmallBoardWin(boardIndex: Int) {
        let board = boards[boardIndex]
        
        // Check for winner
        if let winner = checkWinner(in: board) {
            boardStates[boardIndex] = .won(winner)
            return
        }
        
        // Check for draw (all cells filled)
        if board.allSatisfy({ $0 != .empty }) {
            boardStates[boardIndex] = .draw
        }
    }
    
    private func checkGameWin() {
        // Convert board states to cell states for win checking
        var metaBoard: [CellState] = []
        for state in boardStates {
            switch state {
            case .won(let player):
                metaBoard.append(.played(player))
            default:
                metaBoard.append(.empty)
            }
        }
        
        // Check for winner on meta board
        if let winner = checkWinner(in: metaBoard) {
            gameStatus = .won(winner)
            return
        }
        
        // Check for draw (all boards completed)
        if boardStates.allSatisfy({ $0.isCompleted }) {
            gameStatus = .draw
        }
    }
    
    private func checkWinner(in board: [CellState]) -> Player? {
        // Winning combinations (indices in a 3x3 grid)
        let winPatterns = [
            [0, 1, 2], // Top row
            [3, 4, 5], // Middle row
            [6, 7, 8], // Bottom row
            [0, 3, 6], // Left column
            [1, 4, 7], // Middle column
            [2, 5, 8], // Right column
            [0, 4, 8], // Diagonal \
            [2, 4, 6]  // Diagonal /
        ]
        
        for pattern in winPatterns {
            let cells = pattern.map { board[$0] }
            if let player = cells[0].player,
               cells[1].player == player,
               cells[2].player == player {
                return player
            }
        }
        
        return nil
    }
    
    func resetGame() {
        boards = Array(repeating: Array(repeating: .empty, count: 9), count: 9)
        boardStates = Array(repeating: .active, count: 9)
        currentPlayer = .o
        activeBoardIndex = -1
        gameStatus = .ongoing
        lastMoveMessage = ""
        lastMove = nil
    }
    
    // MARK: - Helper Methods
    
    func position(for index: Int) -> (row: Int, col: Int) {
        (index / 3, index % 3)
    }
    
    func index(row: Int, col: Int) -> Int {
        row * 3 + col
    }
}
