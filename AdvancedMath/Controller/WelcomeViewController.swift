//
//  WelcomeViewController.swift
//  AdvancedMath
//
//  Created by diana on 24.11.2025.
//

import UIKit

class WelcomeViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    

    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        getUserScore()
    }
    
    
    func getUserScore(){
        let userDefaults = UserDefaults.standard
        
        guard let userScore = userDefaults.array(forKey: ViewController.userScoreKey) else {
            print("Userdefaults doesn't contain array with key: \(ViewController.userScoreKey)")
            return
        }
        guard let userScoreArrayOfDictionaries = userScore as? [[String: Any]] else {
            print("Couldn't convert Any to [[String: Any]]")
            return
        }
        
        var text: String = ""
        
        userScoreArrayOfDictionaries.forEach { dictionary in
            if let name = dictionary["name"] as? String, let score = dictionary["score"] as? Int {
                text += "Name: \(name), Score: \(score) \n"
            }
            
            
        }
          
    }

}
