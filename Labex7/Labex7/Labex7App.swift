//
//  Labex7App.swift
//  Labex7
//
//  Created by radin on 2026-03-23.
//

import SwiftUI
internal import CoreData

@main
struct Labex7App: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
