//
//  ContentView.swift
//  Zubear_Practice
//
//  Created by Zubear Nassimi on 2023-10-18.
//

import SwiftUI
import CoreData

struct GameView: View {
    
    @EnvironmentObject var dbHelper: DBHelper
    
    @State private var randomNumber = Int.random(in: 1...25)
    @State private var userGuess: String = ""
    @State private var attemptsLeft: Int = 5
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false

    let username = "Zubear"

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Guess the Number!")
                TextField("Enter your guess", text: $userGuess)
                    .keyboardType(.numberPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Submit") {
                    submitGuess()
                    //for debugging purposes
                    print(#function, "Secret number is - \(randomNumber)")
                }//end of button
                Text("Attempts left: \(attemptsLeft)")
                NavigationLink("Go to Score View", destination: ScoreView())
            }//end of VStack
            .padding()
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("OK")) {
                    if alertTitle == "You Won!" || alertTitle == "You Lost!" {
                        dbHelper.insertGameResult(username: username, correctNumber: randomNumber, guessCount: 5 - attemptsLeft, result: alertTitle == "You Won!")
                        resetGame()
                    }//end of if
                })//end of Alert
            }//end of .alert
        }//end of NavigationView
    }//end of body

    func submitGuess() {
        if let guessedNumber = Int(userGuess) {
            if guessedNumber == randomNumber {
                alertTitle = "You Won!"
                alertMessage = "Congratulations! The correct number was \(randomNumber)"
                showAlert = true
            } else {
                attemptsLeft -= 1
                if attemptsLeft == 0 {
                    alertTitle = "You Lost!"
                    alertMessage = "The correct number was \(randomNumber). Better luck next time!"
                    showAlert = true
                } else {
                    alertTitle = "Try Again"
                    alertMessage = guessedNumber > randomNumber ? "Go Lower!" : "Go Higher!"
                    showAlert = true
                }
            }
        } else {
            alertTitle = "Error"
            alertMessage = "Please enter a valid number."
            showAlert = true
        }
    }//end of submitGuess function

    func resetGame() {
        randomNumber = Int.random(in: 1...25)
        userGuess = ""
        attemptsLeft = 5
    }//end of resetGame function
}//end of struct


#Preview {
    GameView().environmentObject((DBHelper)
        .getInstance())
}

