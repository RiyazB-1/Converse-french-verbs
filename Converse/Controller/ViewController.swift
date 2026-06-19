//
//  ViewController.swift
//  Converse
//
//  Created by english on 2023-11-15.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var btnLogin: UIButton!
    
    @IBOutlet weak var tfEmail: UITextField!
    
    @IBOutlet weak var tfPassword: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func btnLoginTouchUpInside(_ sender: Any) {
        
        let var email : String = tfEmail.text
        
        let var password : String = tfPassword.text
        
        print("Before calling signIn")
        
        FrenchVerbAPI.signIn(email: email , password: password ) { token in
            
            print("Logged in with token \(token)")
            
            Context.loggedUserToken = token
            
            
        }failHandler: { httpStatusCode, errorMessage in
            print("Failed with http code \(httpStatusCode) - \(errorMessage)")
        }
        
        print("After calling signIn")
        
    }
    
}

