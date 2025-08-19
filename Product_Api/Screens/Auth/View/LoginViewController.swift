//
//  LoginViewController.swift
//  Product_Api
//
//  Created by Jayesh on 19/08/25.
//

import UIKit

class LoginViewController: UIViewController {
    
    private var viewmodel = LoginViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.doLogin()
    }
    
    private func doLogin() {
        let loginDetails = Login(email: "vaghanidhara49@gmail.com", password: "WebSite@123!")
        viewmodel.getLogin(loginDetails: loginDetails) { result in
            switch result {
            case .success:
                print("Success")
            case .failure(let error):
                print("error")
            }
        }
    }

}
