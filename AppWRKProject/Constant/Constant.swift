//
//  Constant.swift
//  AppWRKProject
//
//  Created by Aishwarya Batra on 04/12/25.
//

class Constant {
    
    static let sharedInstance = Constant()
    
    private init() { }
        
        var booksArray = [
            BookModel(id: 0, title: "Title 1", shortDescription: "Description 1", status: "Pending"),
            BookModel(id: 1, title: "Title 2", shortDescription: "Description 2", status: "Pending"),
            BookModel(id: 2, title: "Title 3", shortDescription: "Description 3", status: "Pending"),
            BookModel(id: 3, title: "Title 4", shortDescription: "Description 4", status: "Pending")
        ]
}
