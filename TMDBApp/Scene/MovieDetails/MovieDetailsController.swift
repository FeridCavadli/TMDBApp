//
//  MovieDetailsController.swift
//  TMDBApp
//
//  Created by Ferid on 04.02.26.
//

import UIKit


class MovieDetailsController: BaseController {

    var vm: MovieDetailsVM

    init(vm: MovieDetailsVM) {
        self.vm = vm
        super.init(nibName: nil, bundle: nil)
    }

    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    var collectionHeight: NSLayoutConstraint?

    lazy var movieDetailsHeaderView: MovieDetailsHeaderView = {
        var v = MovieDetailsHeaderView()
        v.backgroundColor = UIColor(red: 58/255, green: 63/255, blue: 71/255, alpha: 1.0)
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    lazy var collectionCast: UICollectionView = {
        let l = UICollectionViewFlowLayout()
        l.scrollDirection = .vertical
        l.minimumInteritemSpacing = 65
        l.minimumLineSpacing = 24
        l.sectionInset = .init(top: 28, left: 29, bottom: 0, right: 41)
        let c = UICollectionView(frame: .zero, collectionViewLayout: l)
        c.backgroundColor = .grayBackgorund
        c.delegate = self
        c.dataSource = self
        c.isScrollEnabled = false
        c.translatesAutoresizingMaskIntoConstraints = false
        return c
    }()

    lazy var aboutMovieLabel: UILabel = {
        let label = UILabel()
//        label.text = "Action"
        label.textColor = .white
        label.font = .systemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        return label
    }()

    lazy var aboutMovieLabelView: UIView = {
        var v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    lazy var segmentedC: UISegmentedControl = {
        let items = ["About Movie", "Reviews", "Cast"]
        let s = UISegmentedControl(items: items)
        s.translatesAutoresizingMaskIntoConstraints = false
        s.selectedSegmentIndex = 0
        s.addTarget(
                self,
                action: #selector(segmentChanged),
                for: .valueChanged
            )
        return s
    }()

    lazy var segmentedControlContentView: UIView = {
        var v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    lazy var scrollView: UIScrollView = {
        var s = UIScrollView()
        s.isScrollEnabled = true
        s.backgroundColor = .grayBackgorund
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    lazy var contentView: UIView = {
        var v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionCast
            .register(
                TopImageBottomText.self,
                forCellWithReuseIdentifier: "TopImageBottomText"
            )
        let textChangeColor = [NSAttributedString.Key.foregroundColor: UIColor.white]
        navigationController?.navigationBar.titleTextAttributes = textChangeColor
        navigationItem.title = "Detail"
        navigationItem.largeTitleDisplayMode = .never


        setAboutMovieConstraints()
    }

    @objc func segmentChanged(sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            setAboutMovieConstraints()
        case 1:
            setReviewsConstraints()
        case 2:
            setCastConstraints()
            updateCollectionHeight()
        default: break
        }
    }

    func updateCollectionHeight() {
        DispatchQueue.main.async {
            self.collectionCast.reloadData()
            self.collectionCast.layoutIfNeeded()
            print(self.vm.items.movieCast?.cast?.count ?? 0)
            let contentHeight = self.collectionCast.collectionViewLayout.collectionViewContentSize.height
            print("UPDATE - contentHeight:", contentHeight)
            self.collectionHeight?.constant = contentHeight
            self.view.layoutIfNeeded()
        }
    }

    override func configureViewModel() {
        vm.getItems()
        vm.failure = { error in
            print(error)
        }
        vm.success = {
            self.movieDetailsHeaderView.configureUI(model: self.vm.items)
            self.aboutMovieLabel.text = self.vm.items.movieItems?.overview

            if self.segmentedC.selectedSegmentIndex == 2 {
                    self.updateCollectionHeight()
                }
        }
    }
    override func configureUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(segmentedControlContentView)
        contentView.addSubview(movieDetailsHeaderView)
        contentView.addSubview(segmentedC)

    }

    func setAboutMovieConstraints() {
        collectionCast.removeFromSuperview()
        segmentedControlContentView.addSubview(aboutMovieLabelView)
        aboutMovieLabelView.addSubview(aboutMovieLabel)

        NSLayoutConstraint.activate(
            [
                aboutMovieLabelView.leadingAnchor.constraint(equalTo: segmentedControlContentView.leadingAnchor),
                aboutMovieLabelView.trailingAnchor.constraint(equalTo: segmentedControlContentView.trailingAnchor),
                aboutMovieLabelView.topAnchor.constraint(equalTo: segmentedControlContentView.topAnchor),
                aboutMovieLabelView.bottomAnchor.constraint(equalTo: segmentedControlContentView.bottomAnchor),
                aboutMovieLabel.leadingAnchor.constraint(equalTo: aboutMovieLabelView.leadingAnchor,
                                                         constant: 29),
                aboutMovieLabel.trailingAnchor.constraint(equalTo: aboutMovieLabelView.trailingAnchor,
                                                          constant: -29),
                aboutMovieLabel.topAnchor.constraint(equalTo: aboutMovieLabelView.topAnchor),
                aboutMovieLabel.bottomAnchor.constraint(equalTo: aboutMovieLabelView.bottomAnchor)
            ]
)

    }
    func setReviewsConstraints() {

    }
    func setCastConstraints() {
        aboutMovieLabelView.removeFromSuperview()
        segmentedControlContentView.addSubview(collectionCast)
        print("SET CAST - collectionHeight:", collectionHeight ?? "nil")
        NSLayoutConstraint.activate(
            [
                collectionCast.leadingAnchor
                    .constraint(equalTo: segmentedControlContentView.leadingAnchor),
                collectionCast.trailingAnchor.constraint(equalTo: segmentedControlContentView.trailingAnchor),
                collectionCast.topAnchor.constraint(equalTo: segmentedControlContentView.topAnchor),
                collectionCast.bottomAnchor.constraint(equalTo: segmentedControlContentView.bottomAnchor)
            ]
        )
        if collectionHeight == nil {
            collectionHeight = collectionCast.heightAnchor.constraint(equalToConstant: 0)
            collectionHeight?.isActive = true
        }

    }

    override func configureConstraints() {
        NSLayoutConstraint.activate(
[
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor
                .constraint(equalTo: view.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.topAnchor
                .constraint(equalTo: scrollView.topAnchor, constant: 20),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            movieDetailsHeaderView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            movieDetailsHeaderView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            movieDetailsHeaderView.topAnchor.constraint(equalTo: contentView.topAnchor),
            segmentedC.topAnchor
                .constraint(
                    equalTo: movieDetailsHeaderView.bottomAnchor,
                    constant: 24
                ),
            segmentedC.centerXAnchor
                .constraint(equalTo: contentView.centerXAnchor),
            segmentedC.widthAnchor
                .constraint(equalTo: contentView.widthAnchor, multiplier: 0.8),
            segmentedC.heightAnchor.constraint(equalToConstant: 33),
            segmentedControlContentView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            segmentedControlContentView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            segmentedControlContentView.topAnchor
                .constraint(equalTo: segmentedC.bottomAnchor, constant: 24),
            segmentedControlContentView.bottomAnchor
                .constraint(equalTo: contentView.bottomAnchor) 

        ]
)
    }
}

extension MovieDetailsController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        self.vm.items.movieCast?.cast?.count ?? 0
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionCast.dequeueReusableCell(
            withReuseIdentifier: "TopImageBottomText",
            for: indexPath) as! TopImageBottomText
        guard let model = self.vm.items.movieCast?.cast?[indexPath.row] else {
            return TopImageBottomText()
        }
        cell.configureCell(model: model)
        return cell

    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (view.bounds.width - 135) / 2
        return .init(width: width, height: 123)
    }
}
