//
//  Login.swift
//  Product_Api
//
//  Created by Jayesh on 19/08/25.
//

import Foundation

struct Login: Codable {
    var email: String
    var password: String
}

struct LoginResponse: Codable {
    let success: Bool
    let message: String
}
