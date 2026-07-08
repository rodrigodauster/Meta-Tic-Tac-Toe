//
//  SmallBoardView.swift
//  Meta Tic-Tac-Toe
//
//  Created by Rodrigo Dauster on 27/02/2026.
//

import SwiftUI

struct SmallBoardView: View {
    let boardIndex: Int
    let cells: [CellState]
    let boardState: BoardState
    let isActive: Bool
    let currentPlayer: Player
    let onCellTap: (Int) -> Void
    
    var body: some View {
        ZStack {
            if case .won(let player) = boardState {
                // Show large symbol when board is won - keep grid structure for alignment
                VStack(spacing: 0) {
                    ForEach(0..<3) { row in
                        HStack(spacing: 0) {
                            ForEach(0..<3) { col in
                                Color.clear
                                    .aspectRatio(1.0, contentMode: .fit)
                                
                                if col < 2 {
                                    Divider()
                                        .frame(width: 2)
                                        .background(Color.clear)
                                }
                            }
                        }
                        
                        if row < 2 {
                            Divider()
                                .frame(height: 2)
                                .background(Color.clear)
                        }
                    }
                }
                .overlay(
                    PlayerSymbolView(player: player, size: .large)
                )
            } else if case .draw = boardState {
                // Show draw indicator - keep grid structure for alignment
                VStack(spacing: 0) {
                    ForEach(0..<3) { row in
                        HStack(spacing: 0) {
                            ForEach(0..<3) { col in
                                Color.clear
                                    .aspectRatio(1.0, contentMode: .fit)
                                
                                if col < 2 {
                                    Divider()
                                        .frame(width: 2)
                                        .background(Color.clear)
                                }
                            }
                        }
                        
                        if row < 2 {
                            Divider()
                                .frame(height: 2)
                                .background(Color.clear)
                        }
                    }
                }
                .overlay(
                    DrawIndicatorView()
                )
            } else {
                // Show regular 3x3 grid
                VStack(spacing: 0) {
                    ForEach(0..<3) { row in
                        HStack(spacing: 0) {
                            ForEach(0..<3) { col in
                                let cellIndex = row * 3 + col
                                SmallCellView(
                                    cellState: cells[cellIndex],
                                    isDisabled: !isActive || boardState.isCompleted,
                                    onTap: {
                                        onCellTap(cellIndex)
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
            }
        }
        .aspectRatio(1.0, contentMode: .fit)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(isActive ? currentPlayer.color : Color.black, 
                       lineWidth: isActive ? 6 : 2)
        )
        .animation(.easeInOut(duration: 0.15), value: isActive)
        .animation(.easeInOut(duration: 0.3), value: boardState)
    }
}

struct SmallCellView: View {
    let cellState: CellState
    let isDisabled: Bool
    let onTap: () -> Void
    
    @State private var isShaking = false
    
    var body: some View {
        Button(action: {
            if !isDisabled && cellState == .empty {
                onTap()
            } else if !isDisabled {
                // Invalid move - trigger shake
                withAnimation(.easeInOut(duration: 0.1).repeatCount(3, autoreverses: true)) {
                    isShaking = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    isShaking = false
                }
            }
        }) {
            ZStack {
                Rectangle()
                    .fill(isDisabled ? Color(hex: "#F2F2F7") : Color.white)
                
                if let player = cellState.player {
                    PlayerSymbolView(player: player, size: .small)
                        .transition(.opacity)
                }
            }
            .aspectRatio(1.0, contentMode: .fit)
        }
        .buttonStyle(PlainButtonStyle())
        .offset(x: isShaking ? 3 : 0)
        .animation(.easeInOut(duration: 0.2), value: cellState)
    }
}

struct PlayerSymbolView: View {
    let player: Player
    let size: SymbolSize
    
    enum SymbolSize {
        case small
        case large
        
        var lineWidth: CGFloat {
            switch self {
            case .small: return 3
            case .large: return 8
            }
        }
        
        var fontSize: CGFloat {
            switch self {
            case .small: return 24
            case .large: return 80
            }
        }
    }
    
    var body: some View {
        Text(player.rawValue)
            .font(.system(size: size.fontSize, weight: .bold))
            .foregroundColor(player.color)
    }
}

struct DrawIndicatorView: View {
    var body: some View {
        ZStack {
            Path { path in
                path.move(to: CGPoint(x: 0, y: 0))
                path.addLine(to: CGPoint(x: 100, y: 100))
            }
            .stroke(Color.gray, lineWidth: 3)
            
            Path { path in
                path.move(to: CGPoint(x: 100, y: 0))
                path.addLine(to: CGPoint(x: 0, y: 100))
            }
            .stroke(Color.gray, lineWidth: 3)
        }
        .aspectRatio(1.0, contentMode: .fit)
        .padding(20)
    }
}

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
