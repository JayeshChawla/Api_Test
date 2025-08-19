//
//  LoginViewModel.swift
//  Product_Api
//
//  Created by Jayesh on 19/08/25.
//

import Foundation

class LoginViewModel {
    
    func getLogin(loginDetails: Login, completion: @escaping (Result<Bool, Error>) -> Void) {
        Task {
            do {
                let response = try await ApiManger.shared.request(modelType: LoginResponse.self, type: EndPointItems.login(login: loginDetails))
                print(response)
                completion(.success(true))
            } catch {
                print("Error: \(error.localizedDescription)")
                completion(.failure(error))
            }
        }
    }
}
