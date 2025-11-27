//
//  ScoreDetailViewController.swift
//  AdvancedMath
//
//  Created by diana on 26.11.2025.
//

import UIKit

class ScoreDetailViewController: UIViewController {
    @IBOutlet weak var textLabel: UILabel!
    
    var text: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        textLabel.text = text
    }


    @IBAction func GoBackButton(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
}


