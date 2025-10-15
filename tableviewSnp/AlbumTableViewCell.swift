//
//  AlbumTableViewCell.swift
//  tableviewSnp
//
//  Created by Адлет Жумагалиев on 15.10.2025.
//

import UIKit
import SnapKit

class AlbumTableViewCell: UITableViewCell {
    
    let albumNameLabel = UILabel()
    let albumYearLabel = UILabel()
    let albumImageView = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        albumImageView.contentMode = .scaleAspectFit
        albumImageView.clipsToBounds = true
        contentView.addSubview(albumImageView)
        contentView.addSubview(albumNameLabel)
        contentView.addSubview(albumYearLabel)
        
        albumNameLabel.font = .systemFont(ofSize: 17, weight: .medium)
        albumYearLabel.font = .systemFont(ofSize: 13)
        albumYearLabel.textColor = .secondaryLabel
        
        albumImageView.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview().inset(5)
            make.width.height.equalTo(90)
        }
        
        albumNameLabel.snp.makeConstraints { make in
            make.leading.equalTo(albumImageView.snp.trailing).offset(8)
            make.top.equalToSuperview().inset(11)
        }
        
        albumYearLabel.snp.makeConstraints { make in
            make.top.equalTo(albumNameLabel.snp.bottom).offset(6)
            make.leading.equalTo(albumImageView.snp.trailing).offset(8)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
