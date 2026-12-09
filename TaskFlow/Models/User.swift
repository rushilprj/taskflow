//
//  User.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import Foundation

public struct User: Codable, Identifiable, Equatable {
    public var id: String
    public var name: String
    public var email: String
    public var isPro: Bool
    public var joinedDate: Date
    
    public init(
        id: String = UUID().uuidString,
        name: String,
        email: String,
        isPro: Bool = true,
        joinedDate: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.email = email
        self.isPro = isPro
        self.joinedDate = joinedDate
    }
    
    public var avatarInitials: String {
        let parts = name.split(separator: " ")
        if parts.count >= 2 {
            let first = parts[0].prefix(1)
            let second = parts[1].prefix(1)
            return "\(first)\(second)".uppercased()
        } else if let first = parts.first {
            return String(first.prefix(2)).uppercased()
        }
        return "TF"
    }
}
