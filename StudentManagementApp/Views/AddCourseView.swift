//
//  AddCourseView.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 13/9/25.
//

import SwiftUI

struct AddCourseView: View {
    
    @Environment(\.modelContext) private var modelContex

    @State private var courseName = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            TextField("Course Name", text: $courseName)
                .textFieldStyle(.roundedBorder)
            Spacer()
        }
        .padding(16)
        .toolbar {
            ToolbarItem( placement: .topBarTrailing) {
               
                Button("Save") {
                    let course : Course = Course(name: courseName)
                    modelContex.insert(course)
                    try? modelContex.save()
                }
            }
        }
    }
}

#Preview {
    AddCourseView()
}
