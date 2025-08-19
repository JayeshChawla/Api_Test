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
    case patch = "PATCH"
    case put = "PUT"
    case delete = "DELETE"
}

protocol EndPointTypes {
    var path: String { get }
    var baseUrl: String { get }
    var url: URL? { get }
    var methods: HTTPMethods { get }
    var body: Encodable? { get }
    var task: Request? { get }
    var headers: [String: String]? { get }
}

enum Request {
    case multiPart(_ multiPart: MultipartRequest)
    
    var formData: MultipartRequest {
        switch self {
        case .multiPart(let multipart):
            return multipart
        }
    }
}

enum EndPointItems {
    case getProduct(product: Product)
    case editEmployee(employee: EditEmployee)
    case updateEmployeeStatus(status: UpdateEmployeeStatus)
    case login(login: Login)
}

extension EndPointItems: EndPointTypes {
    var path: String {
        switch self {
        case .getProduct:
            return "products"
        case .editEmployee:
            return "edit-employee"
        case .updateEmployeeStatus:
            return "update-employee-status"
        case .login:
            return "login"
        }
    }
    
    var baseUrl: String {
        switch self {
        case .getProduct:
            return "https://dummyjson.com/"
        case .editEmployee, .updateEmployeeStatus, .login:
            return "http://159.65.145.9:3000/api/v1/"
        }
    }
    
    var url: URL? {
        return URL(string: "\(baseUrl)\(path)")
    }
    
    var methods: HTTPMethods {
        switch self{
        case .getProduct:
            return .get
        case .editEmployee, .updateEmployeeStatus:
            return .patch
        case .login:
            return .post
        }
    }
    
    var body: (any Encodable)? {
        switch self {
        case .getProduct:
            return nil
        case .editEmployee(let employee):
            return employee
        case .updateEmployeeStatus(let status):
            return status
        case .login(let login):
            return login
        }
    }
    
    var task: Request? {
        switch self {
        case .getProduct, .updateEmployeeStatus, .login:
            return nil
        case .editEmployee(let employee):
            
            let boundary = "Boundary-\(UUID().uuidString)"
            
            var multipartRequest = MultipartRequest(boundary: boundary)
            
            multipartRequest.add(key: "user_id", value: employee.userId)
            multipartRequest.add(key: "first_name", value: employee.firstName)
            multipartRequest.add(key: "last_name", value: employee.lastName)
            multipartRequest.add(key: "password", value: employee.password)
            multipartRequest.add(key: "birth_date", value: employee.birthDate)
            multipartRequest.add(key: "contact_number", value: employee.contactNumber)
            multipartRequest.add(key: "emergency_contact_name", value: employee.emergencyContactName)
            multipartRequest.add(key: "emergency_contact_no", value: employee.emergencyContactNo)
            multipartRequest.add(key: "address", value: employee.address)
            multipartRequest.add(key: "department_id", value: employee.departmentId)
            multipartRequest.add(key: "joining_date", value: employee.joiningDate)
            multipartRequest.add(key: "role_id", value: employee.roleId)
            multipartRequest.add(key: "reporting_person_id", value: employee.reportingPersonId)
            
            for branchId in employee.branchIds {
                multipartRequest.add(key: "branch_ids", value: branchId)
            }
            
            print(boundary)
            
            return .multiPart(multipartRequest)
        }
    }
    
    var headers: [String : String]? {
        switch self {
        case .getProduct:
            return nil
        case .editEmployee:
            return [
                "Authorization": "10EEtU7vhbdyF9YaLxfGIckEN9WnyRSwqTL99t0KO3z3kvLjNNSrnzF2V5n06XoK7cB4YAbqX8bNhMkusMiZIfWToN9jOhUEC9eEXaCWiaxK"
            ]
        case .updateEmployeeStatus, .login:
            return [
                "Authorization": "10EEtU7vhbdyF9YaLxfGIckEN9WnyRSwqTL99t0KO3z3kvLjNNSrnzF2V5n06XoK7cB4YAbqX8bNhMkusMiZIfWToN9jOhUEC9eEXaCWiaxK",
                "Content-Type": "application/json"
            ]
        }
    }
}
