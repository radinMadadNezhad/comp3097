//
//  ContentView.swift
//  Labex7
//
//  Created by radin on 2026-03-23.
//

import SwiftUI
internal import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(entity: Student.entity(), sortDescriptors: [NSSortDescriptor(keyPath: \Student.name, ascending: true)])var students:FetchedResults<Student>
    
    @State private var showAddView = false
    
    private func deleteStudents(offset: IndexSet){
        offset.map{
            students[$0]
        }.forEach(viewContext.delete)
        try? viewContext.save()
    }
    
    private func courseList(_ student: Student) -> String{
        let courses = student.courses as? Set<Course> ?? []
        return courses.map{
            $0.title ?? ""
        }.joined(separator: ", ")
    }
    
    var body: some View {
        NavigationView {
            List{
                ForEach(students){
                    student in
                    NavigationLink(destination:
                                    StudentFromView(student:student)){
                        VStack(alignment: .leading){
                            Text(student.name ?? "Unnamed")
                            Text(courseList(student)).font(.caption)
                        }
                    }
                }.onDelete(perform: deleteStudents)
            }
            .navigationTitle("Students")
            .toolbar{
                Button(action: {showAddView = true}){
                    Label("add", systemImage: "plus")
                }
            }
            .sheet(isPresented: $showAddView){
                StudentFromView()
            }
        }
    }
}
    
    struct ContentView_Previews: PreviewProvider{
        static var previews: some View{
            ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
        }
    }
