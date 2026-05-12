//
//  DBHelper.swift
//  Zubear_Practice
//
//  Created by Zubear Nassimi on 2023-10-18.
//

//
//  DBHelper.swift
//  Zubear_nassimi_practice
//
//  Created by Zubear Nassimi on 2023-10-16.
//

import Foundation
import CoreData

class DBHelper: ObservableObject {
    
    @Published var gameResultsList = [GameResult]()
    
    private static var shared: DBHelper?
    private var moc: NSManagedObjectContext
    
    private let ENTITY_NAME = "GameResult"
    private let ATTRIBUTE_USER = "username"
    private let ATTRIBUTE_CORRECT_NUMBER = "correctNumber"
    private let ATTRIBUTE_GUESS_COUNT = "numberOfGuesses"
    private let ATTRIBUTE_RESULT = "result"
    
    static func getInstance() -> DBHelper {
        if self.shared == nil {
            self.shared = DBHelper(context: PersistenceController.preview.container.viewContext)
        }
        return self.shared!
    }
    
    private init(context: NSManagedObjectContext) {
        self.moc = context
    }
    
    func insertGameResult(username: String, correctNumber: Int, guessCount: Int, result: Bool) {
        do {
            let newGameResult = NSEntityDescription.insertNewObject(forEntityName: self.ENTITY_NAME, into: self.moc) as! GameResult
            
            newGameResult.id = UUID()
            newGameResult.username = username
            newGameResult.correctNumber = Int16(correctNumber)
            newGameResult.numberOfGuesses = Int16(guessCount)
            newGameResult.result = result
            
            if self.moc.hasChanges {
                try self.moc.save()
                print(#function, "Successfully saved game result for user: \(username).")
            }
        } catch let err as NSError {
            print(#function, "Unable to insert: \(err)")
        }
    }
    
    func retrieveAllGameResults() {
        let fetchRequest = NSFetchRequest<GameResult>(entityName: self.ENTITY_NAME)
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: self.ATTRIBUTE_GUESS_COUNT, ascending: false)]
        
        do {
            let result = try self.moc.fetch(fetchRequest)
            print(#function, "Total game results fetched: \(result.count)")
            
            if result.count > 0 {
                self.gameResultsList = result
                for gameResult in result {
                    print(#function, "Game Result ID: \(gameResult.id)")
                }
            } else {
                print(#function, "No records in DB.")
            }
        } catch let err as NSError {
            print(#function, "Unable to retrieve all records: \(err)")
        }
    }
}


