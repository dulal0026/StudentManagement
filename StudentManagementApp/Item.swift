//
//  Item.swift
//  StudentManagementApp
//
//  Created by Dulal Hossain on 13/9/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
