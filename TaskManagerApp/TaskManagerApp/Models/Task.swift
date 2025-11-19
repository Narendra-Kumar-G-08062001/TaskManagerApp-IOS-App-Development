//
//  Task.swift
//  TaskManagerApp
//
//  Created by user273908 on 11/13/25.
//

import Foundation

struct Task: Identifiable, Codable, Equatable {
    var id: String = UUID().uuidString
    var title: String
    var details: String?
    var isDone: Bool = false
    var dueDate: Date?
    var createdAt: Date = Date()

    // new: pinned moves to top
    var pinned: Bool = false
}
