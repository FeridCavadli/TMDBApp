//
//  ViewController.swift
//  TMDBApp
//
//  Created by Ferid on 02.02.26.
//

import UIKit

class HomeController: BaseController {

    let vm = HomeVM()

    lazy var collection: UICollectionView = {
        let l = UICollectionViewFlowLayout()
        l.scrollDirection = .vertical
        l.minimumLineSpacing = 24
        let c = UICollectionView(frame: .zero, collectionViewLayout: l)
        c.delegate = self
        c.dataSource = self
        c.translatesAutoresizingMaskIntoConstraints = false
        return c
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.prefersLargeTitles = true
//        navigationItem.largeTitleDisplayMode = .always
        navigationItem.title = "Movies"
        defineState()
    }

    override func configureUI() {
        view.addSubview(collection)
        collection.register(HomeCell.self, forCellWithReuseIdentifier: "HomeCell")
    }

    func defineState() {
        vm.getData()
        vm.failure = { error in
            print(error)
        }
        vm.success = {
//            print(self.vm.items)
            print("Main collection self.viewModel.items.count: \(self.vm.items.count)")
            self.collection.reloadData()
        }
    }
    override func configureConstraints() {
        NSLayoutConstraint.activate([
            collection.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collection.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collection.topAnchor.constraint(equalTo: view.topAnchor),
            collection.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }


}

extension HomeController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        vm.items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collection.dequeueReusableCell(
            withReuseIdentifier: "HomeCell",
            for: indexPath) as! HomeCell
        let model = vm.items[indexPath.row]
        cell.configureCell(model: model)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        .init(width: view.frame.width, height: 318)
    }
}
