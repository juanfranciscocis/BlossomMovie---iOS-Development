//
//  Errors.swift
//  BlossomMovie
//
//  Created by Juan Cisneros on 12/8/25.
//

import Foundation

enum APIConfigError: Error, LocalizedError {
    case fileNotFound
    case dataLoadingFailed(underlyingError: Error)
    case decodingFailed(underlyingError: Error)
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Could not find APIConfig.json in bundle."
        case .dataLoadingFailed(let underlyingError):
            return "Could not load APIConfig.json: \(underlyingError.localizedDescription)"
        case .decodingFailed(let underlyingError):
            return "Could not decode APIConfig.json: \(underlyingError.localizedDescription)"
        }
    }
    
}
