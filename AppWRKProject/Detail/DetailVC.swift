//
//  DetailVC.swift
//  AppWRKProject
//
//  Created by Aishwarya Batra on 04/12/25.
//

import UIKit
import Foundation

class DetailVC: UIViewController {
    
    @IBOutlet private weak var titleLbl: UILabel!
    @IBOutlet private weak var statusLbl: UILabel!
    @IBOutlet private weak var descLbl: UILabel!
    @IBOutlet private weak var btnUpdate: UIButton!
    
    var booksData: BookModel?
    var index = -1
    
    var onStatusUpdate: ((String, Int) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupData()
    }
    
    func setupData() {
        titleLbl.text = booksData?.title
        descLbl.text = booksData?.shortDescription
        statusLbl.text = booksData?.status
        
        if booksData?.status == "Completed" {
            btnUpdate.setTitle("Mark as Pending", for: .normal)
        } else {
            btnUpdate.setTitle("Mark as Completed", for: .normal)
        }
    }
    
}
// MARK: - IBAction
extension DetailVC {
    
    @IBAction private func updateStatus(_ sender: UIButton) {
        onStatusUpdate?(booksData?.status == "Completed" ? "Pending" : "Completed", index)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    @IBAction private func backBtnTapped(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
