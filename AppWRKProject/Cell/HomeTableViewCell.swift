//
//  HomeTableViewCell.swift
//  AppWRKProject
//
//  Created by Aishwarya Batra on 04/12/25.
//

import UIKit

class HomeTableViewCell: UITableViewCell {
    @IBOutlet private weak var titleLbl: UILabel!
    @IBOutlet private weak var descriptionLBl: UILabel!
    @IBOutlet private weak var statusLBL: UILabel!
    
    var lblStatus: UILabel {
        get { return statusLBL }
        set { statusLBL = newValue }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupData (getData: BookModel) {
        titleLbl.text = getData.title
        descriptionLBl.text = getData.shortDescription
        statusLBL.text = getData.status
    }
    
}
