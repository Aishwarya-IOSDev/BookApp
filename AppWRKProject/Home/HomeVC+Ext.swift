//
//  HomeVC+Ext.swift
//  AppWRKProject
//
//  Created by Aishwarya Batra on 04/12/25.
//

import UIKit

extension HomeVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Constant.sharedInstance.booksArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HomeTableViewCell") as! HomeTableViewCell
        cell.setupData(getData: Constant.sharedInstance.booksArray[indexPath.row])
        if indexPath.row == UserDefaultManager.shared.getId() {
            cell.lblStatus.text = UserDefaultManager.shared.getStatus()
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "DetailVC") as! DetailVC
        vc.modalPresentationStyle = .fullScreen
        vc.booksData = Constant.sharedInstance.booksArray[indexPath.row]
        vc.index = indexPath.row
        vc.onStatusUpdate = { [weak self] newValue, indexVal in
            UserDefaultManager.shared.saveId(indexVal)
            UserDefaultManager.shared.saveStatus(newValue)
            Constant.sharedInstance.booksArray[indexPath.row].status = UserDefaultManager.shared.getStatus() ?? ""
            self?.tblvwHome.reloadData()
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
