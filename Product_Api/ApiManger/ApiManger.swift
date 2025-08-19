//
//  ApiManger.swift
//  Product_Api
//
//  Created by Quick tech  on 18/10/24.
//

import Foundation

enum DataError: Error, LocalizedError {
    case invalidURL
    case invalidRespone(statusCode: Int, url: URL)
    case invalidData
    case network(Error?)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidRespone(let statusCode, let url):
            return "Invalid Response (\(statusCode)) from \(url.absoluteString)"
        case .invalidData:
            return "Invalid Data"
        case .network(let error):
            return error?.localizedDescription
        }
    }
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
        
        if let task = type.task {
            request.addValue(task.formData.httpContentTypeHeaderValue, forHTTPHeaderField: "Content-Type")
            request.httpBody = task.formData.httpBody
        } else if let parameters = type.body {
            request.httpBody = try JSONEncoder().encode(parameters)
        }
        request.allHTTPHeaderFields = type.headers
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                guard 200 ... 299 ~= httpResponse.statusCode else {
                    throw DataError.invalidRespone(statusCode: httpResponse.statusCode, url: url)
                }
            }
            
            let decodeData = try JSONDecoder().decode(modelType, from: data)
            return decodeData
        } catch {
            throw DataError.network(error)
        }
    }
}
