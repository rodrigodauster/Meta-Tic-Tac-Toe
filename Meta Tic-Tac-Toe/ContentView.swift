//
//  ContentView.swift
//  Meta Tic-Tac-Toe
//
//  Created by Rodrigo Dauster on 27/02/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var game = GameModel()
    @State private var showInstructions = false
    @State private var showResetConfirmation = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Top Bar
                HStack {
                    // Instructions button
                    Button(action: {
                        showInstructions = true
                    }) {
                        Image(systemName: "questionmark.circle")
                            .font(.title2)
                            .foregroundColor(.blue)
                            .frame(width: 44, height: 44)
                    }
                    
                    Spacer()
                    
                    // Current player indicator
                    VStack(spacing: 4) {
                        if case .won(let winner) = game.gameStatus {
                            Text("\(winner.rawValue) Wins!")
                                .font(.headline)
                                .foregroundColor(winner.color)
                        } else if case .draw = game.gameStatus {
                            Text("Draw!")
                                .font(.headline)
                                .foregroundColor(.gray)
                        } else {
                            Text("\(game.currentPlayer.rawValue)'s Turn")
                                .font(.headline)
                                .foregroundColor(game.currentPlayer.color)
                        }
                    }
                    
                    Spacer()
                    
                    // Reset button (top right - now just for symmetry)
                    Button(action: {
                        showResetConfirmation = true
                    }) {
                        Text("New Game")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                            .frame(width: 80, height: 44)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                .padding(.bottom, 16)
                
                Spacer()
                
                // Game Board - Centered
                GameBoardView(game: game)
                    .padding(.horizontal, 20)
                
                Spacer()
                
                // Bottom area with Undo button
                VStack(spacing: 12) {
                    // Undo button
                    Button(action: {
                        game.undoLastMove()
                    }) {
                        Text("Undo")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: 200)
                            .padding(.vertical, 14)
                            .background(game.canUndo ? Color.blue : Color.gray)
                            .clipShape(Capsule())
                    }
                    .disabled(!game.canUndo)
                    .padding(.bottom, 20)
                }
                .padding(.horizontal)
            }
            .background(Color.white)
            .sheet(isPresented: $showInstructions) {
                InstructionsView()
            }
            .alert("Start New Game?", isPresented: $showResetConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("New Game", role: .destructive) {
                    game.resetGame()
                }
            } message: {
                Text("This will reset the current game.")
            }
        }
    }
}

#Preview {
    ContentView()
}
