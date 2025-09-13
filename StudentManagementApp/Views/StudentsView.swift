//
//  StudentsView.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 13/9/25.
//

import SwiftUI
import SwiftData

struct StudentsView: View {
    
    @Environment(\.modelContext) private var modelContex
    
   @State var course: Course
    
    var body: some View {
       
        List {
            ForEach(course.students) { student in
                NavigationLink {
                    StudentDetailsView(student: student)
                    
                } label: {
                    Text(student.name)
                        .font(Font.title)
                }
            }
            .onDelete(perform: deleteStudents)
        }
        .toolbar {
            ToolbarItem {
                NavigationLink {
                    AddStudentView(course: course)
                } label: {
                    Label("Add Student", systemImage: "plus")
                }
            }
        }
        .navigationTitle(course.name)
    }
    
   
    private func deleteStudents(offsets: IndexSet){
        withAnimation {
            for index in offsets {
                modelContex.delete(course.students[index])
            }
        }
    }
}

#Preview {
    StudentsView(
        course: Course(name: "EEE")
    )
}
