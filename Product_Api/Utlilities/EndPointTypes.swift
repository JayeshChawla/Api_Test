//
//  EndPointTypes.swift
//  Product_Api
//
//  Created by Quick tech  on 18/10/24.
//

import Foundation

enum HTTPMethods: String {
    case get = "GET"
    case post = "POST"
}

protocol EndPointTypes {
    var path: String { get }
    var baseUrl: String { get }
    var url: URL? { get }
    var methods: HTTPMethods { get }
    var body: Encodable? { get }
    var headers: [String: String]? { get }
}

enum EndPointItems {
    case getProduct(product: Product)
}
//'https://dummyjson.com/products'
extension EndPointItems: EndPointTypes {
    var path: String {
        switch self {
        case .getProduct:
            return "products"
        }
    }
    
    var baseUrl: String {
        return "https://dummyjson.com/"
    }
    
    var url: URL? {
        return URL(string: "\(baseUrl)\(path)")
    }
    
    var methods: HTTPMethods {
        switch self{
        case .getProduct:
            return .get
        }
    }
    
    var body: (any Encodable)? {
        return nil
    }
    
    var headers: [String : String]? {
        return nil
    }
    
    
}
