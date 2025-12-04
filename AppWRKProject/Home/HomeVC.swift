//
//  HomeVC.swift
//  AppWRKProject
//
//  Created by Aishwarya Batra on 04/12/25.
//

import UIKit
import Foundation

class HomeVC: UIViewController {
    @IBOutlet private var homeTblview: UITableView!
    
    var tblvwHome: UITableView {
        get { return homeTblview }
        set { homeTblview = newValue }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNib()
    }
    
    func setupNib() {
        let nib = UINib(nibName: "HomeTableViewCell", bundle: nil)
        homeTblview.register(nib, forCellReuseIdentifier: "HomeTableViewCell")
        homeTblview.dataSource = self
        homeTblview.delegate = self
    }
}
