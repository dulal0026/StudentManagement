//
//  Student.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 14/9/25.
//

import Foundation
import SwiftData

@Model
class Student {
    var name: String
    var roll: String
    // Many-to-one: Each student belongs to one course
    var course: Course?

    init(name: String, roll: String, course: Course? = nil) {
        self.name = name
        self.roll = roll
        self.course = course
    }
}
