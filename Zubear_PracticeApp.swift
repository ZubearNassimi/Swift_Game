//
//  Zubear_PracticeApp.swift
//  Zubear_Practice
//
//  Created by Zubear Nassimi on 2023-10-18.
//

import SwiftUI

@main
struct Zubear_PracticeApp: App {
    let dbHelper = DBHelper.getInstance()

    var body: some Scene {
        WindowGroup {
            GameView().environmentObject(self.dbHelper)
        }
    }
}
