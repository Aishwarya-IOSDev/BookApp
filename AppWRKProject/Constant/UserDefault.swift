//
//  UserDefault.swift
//  AppWRKProject
//
//  Created by Aishwarya Batra on 04/12/25.
//

import Foundation

class UserDefaultManager {
    
    static let shared = UserDefaultManager()
    
    private init() {}
    
    private let statusKey = "status"
    private let idKey = "id"
    
    func saveStatus(_ status: String) {
        UserDefaults.standard.set(status, forKey: statusKey)
    }
    
    func getStatus() -> String? {
        return UserDefaults.standard.string(forKey: statusKey)
    }
    
    func saveId(_ id: Int) {
        UserDefaults.standard.set(id, forKey: idKey)
    }
    
    func getId() -> Int? {
        return UserDefaults.standard.integer(forKey: idKey)
    }
}
