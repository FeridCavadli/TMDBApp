//
//  HomeVM.swift
//  TMDBApp
//
//  Created by Ferid on 02.02.26.
//

import Foundation

struct HomeModel: Codable {
    var title: String?
    var movieResultItems: [MovieResult]?
}

class HomeVM {
    let network = HomeManager()
    var success: (() -> ())?
    var failure: ((String) -> ())?

    var items: [HomeModel] = []


    func getData() {
        getNowPlaying()
        getPopular()
        getTopRated()
        getUpcoming()
    }

    func getNowPlaying() {
        network
            .getMovie(
                url: NetworkingHelper.shared
                    .fullURL(endpoint: EndpointType.nowPlaying.setEndpoint())
            ) { movie, error in
            if let error = error {
                self.failure?(error)
            } else if let movie = movie {
                self.items.append(.init(title: "Now Playing",
                                        movieResultItems: movie.results ?? []))
                self.success?()
//                print(self.items)
//                print("""
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        """)
            }
        }
    }

    func getPopular() {
        network
            .getMovie(
                url: NetworkingHelper.shared
                    .fullURL(endpoint: EndpointType.popular.setEndpoint())
            ) { movie, error in
            if let error = error {
                self.failure?(error)
            } else if let movie = movie {
                self.items.append(.init(title: "Popular",
                                        movieResultItems: movie.results ?? []))
                self.success?()
//                print(self.items)
//                print("""
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        """)
            }
        }
    }
    func getTopRated() {
        network
            .getMovie(
                url: NetworkingHelper.shared
                    .fullURL(endpoint: EndpointType.topRated.setEndpoint())
            ) { movie, error in
            if let error = error {
                self.failure?(error)
            } else if let movie = movie {
                self.items.append(.init(title: "Top Rated",
                                        movieResultItems: movie.results ?? []))
                self.success?()
//                print(self.items)
//                print("""
//        - 
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        """)
            }
        }
    }
    func getUpcoming() {
        network
            .getMovie(
                url: NetworkingHelper.shared
                    .fullURL(endpoint: EndpointType.upcoming.setEndpoint())
            ) { movie, error in
            if let error = error {
                self.failure?(error)
            } else if let movie = movie {
                self.items.append(.init(title: "Upcoming",
                                        movieResultItems: movie.results ?? []))
                self.success?()
//                print(self.items)
//                print("""
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        -
//        """)
            }
        }
    }
}
