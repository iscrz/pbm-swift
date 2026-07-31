//
//  PinballMap.swift
//  PinballMap
//
//  Created by Isaac Ruiz on 2/15/25.
//

import Foundation

public enum PinballMap {

    static var baseURL: URL {
        get throws {
            guard let url = URL(string: "https://pinballmap.com/api/v1") else {
                throw URLError(.badURL)
            }
            return url
        }
    }

    public static func request<T: Decodable>(_ endpoint: Endpoint<T>, token: String) async throws -> T {
        var urlRequest = URLRequest(url: endpoint.url)
        urlRequest.setValue(token, forHTTPHeaderField: "X-Api-Token")

        let (data, _) = try await URLSession.shared.data(for: urlRequest)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
