//
//  ViewController.swift
//  AgeChecker
//
//  Created by Nidhi Shah on 12/2/26.
//

import UIKit

class ViewController: UIViewController {

    //MARK - Vars
    
    
    @IBOutlet weak var numberTF: UITextField!
    
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        resultLabel.text=""
    }

    @IBAction func checkB(_ sender: UIButton) {
        view.endEditing(true)
        let text = numberTF.text ?? ""
        guard let age = Int(text) else{
            resultLabel.text="Enter Numbers Only"
            resultLabel.textColor = .red
            return
        }
        
        guard age>=1 && age<=120 else {
            resultLabel.text = " Enter a real age"
            resultLabel.textColor = .red
            return
        }
        resultLabel.textColor = .green
        if age<=12{
            resultLabel.text="Child"
        }else if age<=19 {
            resultLabel.text="Teen"
        }else{
            resultLabel.text="Adult"
        }
    }
    
}

