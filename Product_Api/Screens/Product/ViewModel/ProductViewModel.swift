//
//  ProductViewModel.swift
//  Product_Api
//
//  Created by Quick tech  on 18/10/24.
//

import Foundation

class ProductViewModel {
    
    private let manager = ApiManger()
    var product: [ProductData] = []
    
    func getttingProducts(completion: @escaping (Result <[ProductData], Error>) -> Void) {
        Task {
            do {
                let productResponse = try await ApiManger.shared.request(modelType: Product.self, type: EndPointItems.getProduct(product: Product(products: [])))
                self.product = productResponse.products
                completion(.success(productResponse.products))
            } catch {
                print("Error : \(error)")
                completion(.failure(error))
            }
        }
    }
}


