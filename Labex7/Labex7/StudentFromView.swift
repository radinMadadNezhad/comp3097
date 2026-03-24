//
//  StudentFromView.swift
//  Labex7
//
//  Created by radin on 2026-03-23.
//

import SwiftUI
internal import CoreData

struct StudentFromView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @Environment(\.dismiss) private var dismiss
    
    var student: Student?
    
    @State private var name:String = ""
    @State private var selectedCourses: Set<Course> = []
    
    @FetchRequest(entity: Course.entity(), sortDescriptors: []
    )var courses: FetchedResults<Course>
    
    var body: some View {
        NavigationView{
            Form{
                Section(header:Text("Student Info")){
                    TextField("Name", text: $name)
                }
                Section(header:Text("Courses")){
                    ForEach(courses){
                        course in
                        MultipleSelectionRow(title: course.title ?? "",
                                             isSelected: selectedCourses
                            .contains(course)){
                                if
                                    selectedCourses
                                        .contains(course){
                                    selectedCourses
                                        .remove(course)
                                }else{
                                    selectedCourses.insert(course)
                                }
                    }
                    }
            }
            }
            .navigationTitle(student == nil ? "Add Student" : "Edit Student")
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("Save"){
                        saveStudent()
                    }
                }
            }
            .onAppear{
                loadData()
            }
        }
    }
    
    private func loadData(){
        if let student = student{
            name = student.name ?? ""
            selectedCourses = student.courses as?
                Set<Course> ?? []
        }
    }
    private func saveStudent(){
        if let s = student{
            s.name = name
            s.courses = selectedCourses as NSSet
        }else{
            let s = Student(context: viewContext)
            s.id = UUID()
            s.name = name
            s.courses = selectedCourses as NSSet
        }
        try? viewContext.save()
        dismiss()
    }
}

#Preview {
    StudentFromView()
}
