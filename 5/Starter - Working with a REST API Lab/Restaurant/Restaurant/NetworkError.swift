//
//  NetworkError.swift
//  Restaurant
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case badStatusCode(Int)

    var errorDescription: String? {
        switch self {
        case .badStatusCode(400):
            return "The server could not understand the request. Please check your order and try again."
        case .badStatusCode(404):
            return "The requested resource could not be found."
        case .badStatusCode(500...599):
            return "The server is having trouble. Please try again later."
        case .badStatusCode(let statusCode):
            return "The server returned error \(statusCode)."
        }
    }
}
