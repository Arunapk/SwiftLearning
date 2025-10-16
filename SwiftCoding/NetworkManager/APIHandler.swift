//
//  APIHandler.swift
//  SwiftCoding
//
//  Created by Arunpandikumar MAC Book Pro on 22/10/24.
//

import Alamofire

// Define the NetworkManager as a Singleton
class NetworkManager {
    
    // Shared instance for global access
    static let shared = NetworkManager()
    
    // Base URL (if required)
    private let baseURL = "https://jsonplaceholder.typicode.com"
    
    // Prevent external initialization
    private init() {}
    
    // Generic method to make an API request
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod,
        parameters: [String: Any]? = nil,
        headers: HTTPHeaders? = nil,
        completion: @escaping (Result<T, AFError>) -> Void
    ) {
        // Full URL for the endpoint
        let url = baseURL + endpoint
        
        // Make the API call using Alamofire
        AF.request(url, method: method, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
            .validate() // Automatically validates the request for status codes between 200-299
            .responseDecodable(of: T.self) { response in
                switch response.result {
                case .success(let data):
                    completion(.success(data))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}

