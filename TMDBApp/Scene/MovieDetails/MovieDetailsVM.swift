//
//  MovieDetailsVM.swift
//  TMDBApp
//
//  Created by Ferid on 04.02.26.
//

import Foundation



struct MovieModel {
    var movieItems: MovieDetails?
    var movieCast: MovieCast?
}


class MovieDetailsVM {

    let manager = MovieDetailsManager()
    let managerCast = CastManager()

    var success: (() -> ())?
    var failure: ((String) -> ())?

    var items = MovieModel()

    var id: Int

    init(id: Int) {
        self.id = id
    }

    func getItems() {
        getMovieCast()
        getMovieDetails()
    }



    func getMovieDetails() {
        print(NetworkingHelper.shared.fullURL(
            endpoint: MovieDetailsEndpoint.details(id: id).path))
        manager
            .getMovie(
                url: NetworkingHelper.shared
                    .fullURL(
                        endpoint: MovieDetailsEndpoint.details(id: id).path
                    )) { details, error in
                        if let error = error {
                            self.failure?(error)
                        } else if let details {
                            self.items.movieItems = details
                            self.success?()
                        }
                    }
    }

    func getMovieCast() {
        print(NetworkingHelper.shared.fullURL(
            endpoint: CastEndpoint.cast(id: id).path))
        managerCast.getMovieCast(
            url: NetworkingHelper.shared
                .fullURL(
                    endpoint: CastEndpoint.cast(id: id).path
                )) { details, error in
                    if let error = error {
                        self.failure?(error)
                    } else if let details {
                        self.items.movieCast = details
                        self.success?()
                    }
                }
    }
}
