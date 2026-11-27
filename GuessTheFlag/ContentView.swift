//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Brent Yazel on 11/22/26.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var answer = Int.random(in: 0...2)
    @State private var showScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    @State private var numQuestions = 0
    @State private var showEndGame = false
    @State private var performance = ""
    @State private var usedCountries = Set<String>()
    
    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
            .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                Text("Guess the Flag")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                
                VStack(spacing: 15){
                    VStack {
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))
                        Text(countries[answer])
                            .font(.largeTitle.weight(.semibold))
                        
                    }
                    ForEach(0..<3) { i in
                        Button {
                            flagTapped(i)
                        } label: {
                            Image(countries[i])
                                .clipShape(.capsule)
                                .shadow(radius: 5)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                
                Spacer()
            }
            .padding()
            
        }
        .alert(scoreTitle, isPresented: $showScore) {
            Button("Continue", action: newQuestion)
        } message: {
            Text("Your score is \(score)")
        }
        .alert("Game Over", isPresented: $showEndGame){
            Button("Restart Game", systemImage: "restart", action: restartGame)
        } message: {
            Text("Your final score is \(score) out of 8\n\(performance)")
        }
    }
    
    func flagTapped(_ guess: Int){
        if guess == answer {
            score += 1
            scoreTitle = "Correct"
        } else {
            scoreTitle = "Incorrect\nThat is the flag of \(countries[guess])"
        }
        numQuestions += 1
        if numQuestions >= 8 {
            if score == 8 {
                performance = "Perfect score!"
            } else if score > 6 {
                performance = "Good job!"
            } else if score > 4 {
                performance = "Average Joe"
            } else {
                performance = "Good luck next time!"
            }
            showEndGame = true
        } else {
            showScore = true
        }
    }
    
    func newQuestion() {
        usedCountries.insert(countries[answer])
        while usedCountries.contains(countries[answer]) {
            countries.shuffle()
            answer = Int.random(in: 0...2)
        }
    }
    
    func restartGame() {
        score = 0
        numQuestions = 0
        usedCountries.removeAll()
        newQuestion()
    }
}

#Preview {
    ContentView()
}
