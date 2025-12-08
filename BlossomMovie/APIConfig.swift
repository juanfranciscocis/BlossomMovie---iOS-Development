//
//  APIConfig.swift
//  BlossomMovie
//
//  Created by Juan Cisneros on 12/8/25.
//

import Foundation



struct APIConfig: Decodable {
    let tmdbBaseURL: String
    let tmbdAPIKey: String
    
    
    static let shared: APIConfig? = {

        do {
            return try loadConfig()
        } catch {
            print("Error loading APIConfig: \(error.localizedDescription)")
            return nil
        }
              
    }()
    
    private static func loadConfig() throws -> APIConfig {
        guard let url =  Bundle.main.url(forResource: "APIConfig", withExtension: "json") else {
            throw APIConfigError.fileNotFound
        }
        
        do {
            let data = try Data(contentsOf: url) // This is where we read the data from the file
            return try JSONDecoder().decode(APIConfig.self, from: data)
        } catch let error as DecodingError {
            throw APIConfigError.decodingFailed(underlyingError: error)
        } catch {
            throw APIConfigError.dataLoadingFailed(underlyingError: error)
        }
    }
    
}



