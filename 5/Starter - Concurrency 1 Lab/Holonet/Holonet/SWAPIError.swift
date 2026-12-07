//
//  SWAPIError.swift
//  Holonet
//
//  Created by Joseph Swensen on 12/5/26.
//
import Foundation

enum SWAPIError: Error, LocalizedError {
    case badURL
    case badStatusCode(Int)
    
    var errorDescription: String? {
        switch self {
        case .badURL:
            return "That address isn't a valid URL."
        case .badStatusCode(let code):
            return "The server returned error \(code)."
        }
    }
}
