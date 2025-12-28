//
//  ListViewCell.swift
//  Movie App
//
//  Created by mai K on 25/12/2025.
//

import UIKit

class ListViewCell: UITableViewCell {

    @IBOutlet weak var movieNameLabel: UILabel!
    
    @IBOutlet weak var subtitleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func configure(movie : Movie) {
        movieNameLabel.text = movie.title
        subtitleLabel.text = "\(movie.genre) • \(movie.year)"
        
    }
    
}
