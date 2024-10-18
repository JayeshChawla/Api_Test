//
//  ApiManger.swift
//  Product_Api
//
//  Created by Quick tech  on 18/10/24.
//

import Foundation

enum DataError: Error {
    case invalidURL
    case invalidRespone
    case invalidData
    case network(Error?)
}

class ApiManger {
    
    static let shared = ApiManger()
    
    func request<T: Codable>(
        modelType: T.Type,
        type: EndPointTypes
    ) async throws -> T {
        guard let url = type.url else { throw DataError.invalidURL }
        
        var request = URLRequest(url: url)
        request.httpMethod = type.methods.rawValue
        if let parameters = type.body {
            request.httpBody = try JSONEncoder().encode(parameters)
        }
        request.allHTTPHeaderFields = type.headers
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                guard 200 ... 299 ~= httpResponse.statusCode else {
                    throw DataError.invalidRespone
                }
            }
            
            let decodeData = try JSONDecoder().decode(modelType, from: data)
            return decodeData
        } catch {
            throw DataError.network(error)
        }
    }
}
