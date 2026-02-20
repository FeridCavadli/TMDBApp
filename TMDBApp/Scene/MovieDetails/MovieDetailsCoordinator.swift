//
//  MovieDetailsCoordinator.swift
//  TMDBApp
//
//  Created by Ferid on 17.02.26.
//

import UIKit

protocol Coordinator {
    var navigationController: UINavigationController { get set }
    var childCoordinators: [Coordinator] { get set }

    func start()
}

class MovieDetailsCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController

    init(
        navigationController: UINavigationController
    ) {

        self.navigationController = navigationController
    }

    func start() {

    }

    func showMovieDetails(id: Int) {
        let movieDetailsController = MovieDetailsController(
            vm: MovieDetailsVM(id: id)
        )
        movieDetailsController.coordinator = self
        navigationController
            .pushViewController(movieDetailsController, animated: true)
    }

}
