//
//  Employee.swift
//  Product_Api
//
//  Created by Quick tech  on 13/08/25.
//

import Foundation

import Foundation

struct EditEmployee: Codable {
    var userId: String
    var firstName: String
    var lastName: String
    var password: String
    var birthDate: String
    var contactNumber: String
    var emergencyContactName: String
    var emergencyContactNo: String
    var address: String
    var departmentId: String
    var branchIds: [String]
    var joiningDate: String
    var roleId: String
    var reportingPersonId: String
    
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case firstName = "first_name"
        case lastName = "last_name"
        case password
        case birthDate = "birth_date"
        case contactNumber = "contact_number"
        case emergencyContactName = "emergency_contact_name"
        case emergencyContactNo = "emergency_contact_no"
        case address
        case departmentId = "department_id"
        case branchIds = "branch_ids"
        case joiningDate = "joining_date"
        case roleId = "role_id"
        case reportingPersonId = "reporting_person_id"
    }
}

struct EditEmployeeResponse: Codable {
    let success: Bool
    let message: String?
}
