//
//  Product.swift
//  Product_Api
//
//  Created by Quick tech  on 18/10/24.
//

import Foundation

struct Product: Codable {
    let products: [ProductData]
}

struct ProductData: Codable {
    let title: String
    let description: String
    let price: Double
    let images: [String]
}

