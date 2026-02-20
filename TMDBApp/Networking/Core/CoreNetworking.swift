//
//  CoreNetworking.swift
//  TMDBApp
//
//  Created by Ferid on 02.02.26.
//

import Alamofire
import Foundation

class CoreNetworking {
    func getMovieData/*<T: Codable>*/(
        url: String,
        completion: @escaping ((Movie?, String?) -> ())
    ) {

        AF.request(url,
                   method: .get,
                   parameters: nil,
                   encoding: URLEncoding.default,
                   headers: NetworkingHelper.shared.headers).responseData { response in
            switch response.result {
            case .success(let data):
                do {
                    let result = try JSONDecoder().decode(
                        Movie.self,
                        from: data )
                    completion(result, nil)
                } catch {
                    completion(nil, error.localizedDescription)
                }
            case .failure(let error):
                completion(nil, error.localizedDescription)
            }
        }
    }
}
