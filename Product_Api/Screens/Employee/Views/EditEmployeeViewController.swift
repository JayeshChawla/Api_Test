//
//  EditEmployeeViewController.swift
//  Product_Api
//
//  Created by Jayesh on 13/08/25.
//

import UIKit

class EditEmployeeViewController: UIViewController {

    private let editViewModel = EmployeeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.editEmployeeDetails()
    }

    private func editEmployeeDetails() {
        let details = EditEmployee(
            userId: "7",
            firstName: "normal",
            lastName: "admin",
            password: "WebSite@123!",
            birthDate: "2000-06-01",
            contactNumber: "9878589658",
            emergencyContactName: "father",
            emergencyContactNo: "8787566787",
            address: "surat",
            departmentId: "1",
            branchIds: ["1", "2"],
            joiningDate: "2017-06-01",
            roleId: "1",
            reportingPersonId: "1"
        )
        
        editViewModel.updateEmployee(employeeDetails: details) { result in
            switch result {
            case .success(let success):
                print("Success")
            case .failure(let failure):
                print("Failure")
            }
        }
    }
}
