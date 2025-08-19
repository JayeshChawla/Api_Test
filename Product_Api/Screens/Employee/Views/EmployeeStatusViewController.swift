//
//  EmployeeStatusViewController.swift
//  Product_Api
//
//  Created by Jayesh on 18/08/25.
//

import UIKit

class EmployeeStatusViewController: UIViewController {

    private let viewmodel = EmployeeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.updateStatus()
    }

    private func updateStatus() {
        let statusUpdate = UpdateEmployeeStatus(userId: "2", status: "active")
        viewmodel.updateEmployeeStatus(status: statusUpdate) { result in
            switch result {
            case .success(let _):
                print("Success")
            case .failure(let _):
                print("Error")
            }
        }
    }
}
