//
//  StudentDetailsView.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 13/9/25.
//

import SwiftUI

struct StudentDetailsView: View {
    var student: Student
    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .center) {
                Text(student.name)
                    .font(.title)
                Spacer()
                Text(student.roll)
                    .font(.title)
            }
            .padding(16)
            Spacer()
        }
    }
}

#Preview {
    StudentDetailsView(
        student: Student(
            name: "Abid",
            roll: "060204025"
        )
    )
}

