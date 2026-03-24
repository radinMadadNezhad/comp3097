//
//  Persistence.swift
//  Labex7
//
//  Created by radin on 2026-03-23.
//

internal import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    @MainActor
    static let preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        for _ in 0..<10 {
            
        }
        do {
            try viewContext.save()
        } catch {
            // Replace this implementation with code to handle the error appropriately.
            // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "Labex7")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        seedCoursesIfNeeded(context: self.container.viewContext)
        container.viewContext.automaticallyMergesChangesFromParent = true
        
    }
    
    private func seedCoursesIfNeeded(context: NSManagedObjectContext){
        let request : NSFetchRequest<Course> = Course.fetchRequest()
        do{
            let count = try context.count(for:request)
            if count == 0 {
                let courseNames = [
                    "Math",
                    "English",
                    "Science",
                    "Art",
                    "History"
                ]
                for name in courseNames {
                    let course = Course(context: context)
                    course.title = name
                    course.id = UUID()
                }
                try context.save()
                
            }
        }catch{
            print("\(error)")
        }
    }
}
