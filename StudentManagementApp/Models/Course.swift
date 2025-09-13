//
//  Course.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 13/9/25.
//

import Foundation
import SwiftData

@Model
class Course {
    var name: String
    // One-to-many: A course has many students
    @Relationship(deleteRule: .cascade, inverse: \Student.course)
    var students: [Student] = []
    
    init(name: String) {
        self.name = name
    }
}




