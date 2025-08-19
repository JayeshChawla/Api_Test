//
//  EmployeeViewModel.swift
//  Product_Api
//
//  Created by Jayesh on 13/08/25.
//

import Foundation

class EmployeeViewModel {
    
    func updateEmployee(employeeDetails: EditEmployee, completion: @escaping (Result<Bool, Error>) -> Void) {
        Task {
            do {
                let response = try await ApiManger.shared.request(modelType: EditEmployeeResponse.self, type: EndPointItems.editEmployee(employee: employeeDetails))
                print(response)
                completion(.success(true))
            } catch {
                print("Error: \(error.localizedDescription)")
                completion(.failure(error))
            }
        }
    }
    
    func updateEmployeeStatus(status: UpdateEmployeeStatus, completion: @escaping (Result<Bool, Error>) -> Void) {
        Task {
            do {
                let response = try await ApiManger.shared.request(modelType: UpdateEmployeeStatusResponse.self, type: EndPointItems.updateEmployeeStatus(status: status))
                print(response)
            } catch {
                print("Error: \(error.localizedDescription)")
                completion(.failure(error))
            }
        }
    }
}
