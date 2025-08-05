import SwiftUI

struct ContentView: View {
    
    let pick = ["🪨", "📄", "✂️"]
    
    @State private var selectedPick = Int.random(in: 0..<3)
    @State private var shouldWin = Bool.random()
    @State private var score = 0
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Score: \(score)")
                .font(.largeTitle)
            
            Text("App chose: \(pick[selectedPick].capitalized)")
                .font(.title)
            
            Text(shouldWin ? "Try to Win" : "Try to Lose")
                .font(.headline)
                .foregroundColor(shouldWin ? .green : .red)
            
            HStack(spacing: 20) {
                ForEach(0..<pick.count) { index in
                    Button {
                        playerTapped(index)
                    } label: {
                        Text(pick[index])
                            .font(.system(size: 70))
                    }
                }
            }
        }
        .padding()
    }
    
    func playerTapped(_ playerChoice: Int) {
        let didPlayerWin =
            (playerChoice == 0 && selectedPick == 2) ||
            (playerChoice == 1 && selectedPick == 0) ||
            (playerChoice == 2 && selectedPick == 1)
        
        score += (shouldWin == didPlayerWin) ? 1 : -1
        
        // Наступний раунд
        selectedPick = Int.random(in: 0..<pick.count)
        shouldWin.toggle()
    }
}

#Preview {
    ContentView()
}
