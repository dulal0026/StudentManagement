//
//  AddStudentView.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 13/9/25.
//

import SwiftUI
import SwiftData

struct AddStudentView: View {
    
    @Environment(\.modelContext) private var modelContex
    
    var course: Course
    
    @State private var studentName = ""
    @State private var studentRole = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            TextField("Student Name", text: $studentName)
                .textFieldStyle(.roundedBorder)
            TextField("Student Roll", text: $studentRole)
                .textFieldStyle(.roundedBorder)
            Spacer()
        }
        .padding(12)
        .toolbar {
            ToolbarItem( placement: .topBarTrailing) {
               
                Button("Save") {
                    let student = Student(name: studentName, roll: studentRole, course: course)
                    modelContex.insert(student)
                    try? modelContex.save()
                }
            }
        }
    }
}

#Preview {
    AddStudentView(
        course: Course(
            name: "Computer Science and Engineer"
        )
    )
}
