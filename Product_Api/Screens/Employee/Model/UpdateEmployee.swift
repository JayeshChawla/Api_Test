//
//  UpdateEmployee.swift
//  Product_Api
//
//  Created by Jayesh on 18/08/25.
//

import Foundation

struct UpdateEmployeeStatus: Codable {
    var userId: String
    var status: String

    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case status
    }
}

struct UpdateEmployeeStatusResponse: Codable {
    let success: Bool
    let message: String
}
