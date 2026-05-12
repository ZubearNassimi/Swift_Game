//
//  ScoreView.swift
//  Zubear_Practice
//
//  Created by Zubear Nassimi on 2023-10-18.
//

import SwiftUI

struct ScoreView: View {
    
    @EnvironmentObject var dbHelper: DBHelper
    
    @State private var filter: String = "all"
    
    private let filterOptions = ["all", "won", "lost"]

    var body: some View {
        VStack {
            Picker("Filter Options", selection: $filter) {
                ForEach(filterOptions, id: \.self) { option in
                    Text(option)
                }//end of forEach
            }//end of picker
            .pickerStyle(SegmentedPickerStyle())
            .padding()

            List(filteredResults(), id: \.id) { result in
                VStack(alignment: .leading) {
                    Text("Username: \(result.username ?? "")")
                    Text("Correct Number: \(result.correctNumber)")
                    Text("Guesses Used: \(result.numberOfGuesses)")
                    Text("Result: \(result.result ? "Won" : "Lost")")
                }//end of inner VStack
            }//end of list
        }//end of outer VStack
        .onAppear {
            dbHelper.retrieveAllGameResults()
        }//end of .onAppear
    }//end of body

    func filteredResults() -> [GameResult] {
        if filter == "won" {
            return dbHelper.gameResultsList.filter { $0.result }
        } else if filter == "lost" {
            return dbHelper.gameResultsList.filter { !$0.result }
        } else { // "all"
            return dbHelper.gameResultsList
        }
    }//end of filteredResults function
}//end of struct

#Preview {
    ScoreView().environmentObject((DBHelper)
        .getInstance())
}
