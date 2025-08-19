import Foundation

public struct MultipartRequest {
    public let boundary: String
    private let separator = "\r\n"
    private var data: Data

    public init(boundary: String = UUID().uuidString) {
        self.boundary = boundary
        self.data = Data()
    }

    private mutating func appendBoundarySeparator() {
        data.append(string: "--\(boundary)\(separator)")
    }

    private func disposition(_ key: String) -> String {
        "Content-Disposition: form-data; name=\"\(key)\""
    }

    public mutating func add(key: String, value: String) {
        appendBoundarySeparator()
        data.append(string: disposition(key) + separator + separator)
        data.append(string: value + separator)
    }

    public mutating func add(key: String, fileName: String, fileMimeType: String, fileData: Data) {
        appendBoundarySeparator()
        data.append(string: disposition(key) + "; filename=\"\(fileName)\"" + separator)
        data.append(string: "Content-Type: \(fileMimeType)" + separator + separator)
        data.append(fileData)
        data.append(string: separator)
    }

    public var httpContentTypeHeaderValue: String {
        "multipart/form-data; boundary=\(boundary)"
    }

    public var httpBody: Data {
        var bodyData = data
        bodyData.append(string: "--\(boundary)--\(separator)")
        return bodyData
    }

    public func debugPrintBody() {
        if let bodyString = String(data: httpBody, encoding: .utf8) {
            print("------ MULTIPART BODY START ------")
            print(bodyString)
            print("------ MULTIPART BODY END ------")
        }
    }
}

private extension Data {
    mutating func append(string: String) {
        if let stringData = string.data(using: .utf8) {
            self.append(stringData)
        }
    }
}
