//
//  ViewController.swift
//  Two Buttons
//
//  Created by Oscar Duran on 12/7/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet var Label: UILabel!
    @IBOutlet var textField: UITextField!
    @IBAction func setTextButtonTap(_ sender: UIButton) {
        Label.text = textField.text
    }
    @IBAction func clearTextButtonTap(_ sender: UIButton) {
        textField.text = ""
        Label.text = ""
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

