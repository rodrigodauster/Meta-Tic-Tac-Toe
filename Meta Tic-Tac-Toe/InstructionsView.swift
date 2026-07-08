//
//  InstructionsView.swift
//  Meta Tic-Tac-Toe
//
//  Created by Rodrigo Dauster on 27/02/2026.
//

import SwiftUI

struct InstructionsView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Section {
                        Text("META TIC-TAC-TOE RULES")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("The goal is to win three small boards in a row on the large grid.")
                            .font(.body)
                    }
                    
                    Section {
                        Text("THE BOARD")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("You see 9 small tic-tac-toe grids arranged in a 3×3 pattern. Each small grid is a standard tic-tac-toe board.")
                            .font(.body)
                    }
                    
                    Section {
                        Text("TAKING TURNS")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("O plays first. Players alternate placing their symbol (O or X) in small cells.")
                            .font(.body)
                    }
                    
                    Section {
                        Text("WHERE TO PLAY")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("The grid with the yellow border shows where you must play next.")
                            .font(.body)
                            .padding(.bottom, 8)
                        
                        Text("On the first move, O can play anywhere in any grid.")
                            .font(.body)
                            .padding(.bottom, 8)
                        
                        Text("After that, WHERE you play determines WHERE your opponent plays next.")
                            .font(.body)
                            .fontWeight(.semibold)
                            .padding(.bottom, 8)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("EXAMPLE:")
                                .font(.body)
                                .fontWeight(.semibold)
                            
                            Text("If you place your symbol in the top-right cell of a small grid, your opponent must play somewhere in the top-right grid of the large board.")
                                .font(.body)
                        }
                        .padding()
                        .background(Color(hex: "#F2F2F7"))
                        .cornerRadius(8)
                        .padding(.bottom, 8)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("SPECIAL CASE:")
                                .font(.body)
                                .fontWeight(.semibold)
                            
                            Text("If you send your opponent to a grid that is already won or completely filled, they can play in any available grid.")
                                .font(.body)
                        }
                        .padding()
                        .background(Color(hex: "#FFF3CD"))
                        .cornerRadius(8)
                    }
                    
                    Section {
                        Text("WINNING A SMALL GRID")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("Get three in a row (horizontal, vertical, or diagonal) in any small grid to win that grid. The entire grid becomes a large O or X.")
                            .font(.body)
                            .padding(.bottom, 8)
                        
                        Text("Once a grid is won, no more moves can be played there.")
                            .font(.body)
                    }
                    
                    Section {
                        Text("WINNING THE GAME")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("Win three small grids in a row (horizontal, vertical, or diagonal) on the large board to win the game.")
                            .font(.body)
                            .fontWeight(.semibold)
                            .foregroundColor(Color(hex: "#007AFF"))
                    }
                    
                    Section {
                        Text("STRATEGY TIP")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("Think ahead! Each move controls where your opponent plays next. Sometimes it is better to lose a small grid to control the board position.")
                            .font(.body)
                            .italic()
                    }
                    
                    Section {
                        Text("DRAW")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("If all moves are exhausted and no player has three grids in a row, the game is a draw.")
                            .font(.body)
                    }
                    
                    Section {
                        Text("NEW GAME")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        Text("Tap \"New Game\" at any time to restart.")
                            .font(.body)
                    }
                    
                    Divider()
                        .padding(.vertical, 8)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("REFERENCES")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("Wikipedia - Ultimate tic-tac-toe")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("Medium - Meta TicTacToe Rules")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("How to Play")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    InstructionsView()
}
