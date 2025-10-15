//
//  ViewController.swift
//  tableviewSnp
//
//  Created by Адлет Жумагалиев on 15.10.2025.
//

import UIKit

class ViewController: UIViewController {
    
    var album = Album(name: "", year: "", image: "")
    
    lazy var albumImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    lazy var albumNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 17, weight: .bold)
        return label
    }()
    
    lazy var albumYearLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        albumNameLabel.text = album.name
        albumYearLabel.text = album.year
        albumImageView.image = UIImage(named: album.image)
        view.backgroundColor = .white
        // Do any additional setup after loading the view.
        setupUI()
    }
    
    func setupUI() {
        view.addSubview(albumImageView)
        view.addSubview(albumNameLabel)
        view.addSubview(albumYearLabel)
        
        albumImageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(50)
            make.leading.trailing.equalToSuperview().inset(46)
            make.width.height.equalTo(300)
        }
        
        albumNameLabel.snp.makeConstraints { make in
            make.top.equalTo(albumImageView.snp.bottom).offset(24)
            make.leading.equalToSuperview().inset(46)
        }
        
        albumYearLabel.snp.makeConstraints { make in
            make.top.equalTo(albumNameLabel.snp.bottom).offset(8)
            make.leading.equalToSuperview().inset(46)
        }
    }


}

