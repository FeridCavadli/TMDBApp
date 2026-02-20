//
//  MovieDetailsHeaderView.swift
//  TMDBApp
//
//  Created by Ferid on 13.02.26.
//

import UIKit

class MovieDetailsHeaderView: UIView {

    lazy var movieBackdropImage: UIImageView = {
        let i = UIImageView()
        i.translatesAutoresizingMaskIntoConstraints = false
        i.contentMode = .scaleAspectFill
        return i
    }()

    lazy var moviePosterImage: UIImageView = {
        let i = UIImageView()
        i.translatesAutoresizingMaskIntoConstraints = false
        i.contentMode = .scaleAspectFill
        i.layer.cornerRadius = 16
        i.clipsToBounds = true
        return i
    }()

    lazy var movieName: UILabel = {
        let l = UILabel()
        l.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        l.translatesAutoresizingMaskIntoConstraints = false
        l.text = ""
        l.numberOfLines = 0
        l.lineBreakMode = .byWordWrapping
        l.textColor = .white
        return l
    }()

    lazy var infoStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 12
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        stack.addArrangedSubview(yearStackView)
        stack.addArrangedSubview(separator1)
        stack.addArrangedSubview(timeStackView)
        stack.addArrangedSubview(separator2)
        stack.addArrangedSubview(genreStackView)
        return stack
    }()

    lazy var yearStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        stack.addArrangedSubview(calendarIcon)
        stack.addArrangedSubview(yearLabel)


        return stack
    }()

    lazy var timeStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        stack.addArrangedSubview(clockIcon)
        stack.addArrangedSubview(durationLabel)


        return stack
    }()

    lazy var genreStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        stack.addArrangedSubview(ticketIcon)
        stack.addArrangedSubview(genreLabel)


        return stack
    }()

    lazy var calendarIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "calendar")
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 16).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return imageView
    }()

    lazy var yearLabel: UILabel = {
        let label = UILabel()
        label.text = "2021"
        label.textColor = .gray
        label.font = .systemFont(ofSize: 14)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    lazy var separator1: UILabel = {
        let label = UILabel()
        label.text = "|"
        label.textColor = .gray
        label.font = .systemFont(ofSize: 30)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    lazy var clockIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "clock")
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 16).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return imageView
    }()

    lazy var durationLabel: UILabel = {
        let label = UILabel()
        label.text = "148 Minutes"
        label.textColor = .gray
        label.font = .systemFont(ofSize: 14)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    lazy var separator2: UILabel = {
        let label = UILabel()
        label.text = "|"
        label.textColor = .gray
        label.font = .systemFont(ofSize: 30)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    lazy var ticketIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "ticket")
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 16).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return imageView
    }()

    lazy var genreLabel: UILabel = {
        let label = UILabel()
        label.text = "Action"
        label.textColor = .gray
        label.font = .systemFont(ofSize: 14)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()


    override init(frame: CGRect) {
        super.init(frame: frame)
//        configureUI()
        setupUI()
        configureConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configureUI(model: MovieModel) {
        let url = NetworkingHelper.shared.imageBaseURL
        self.movieName.text = model.movieItems?.originalTitle ?? "originalTitle is nil"
        self.movieBackdropImage
            .getImageURL(url: url + (model.movieItems?.backdropPath ?? "Backdrop Image is nil"))
        self.moviePosterImage
            .getImageURL(url: url + (
                model.movieItems?.posterPath ?? "Poster Image is nil"))
        self.yearLabel.text = model.movieItems?.releaseDate
        self.durationLabel.text = String(model.movieItems?.runtime ?? 0)
        self.genreLabel.text = model.movieItems?.genres?
            .map { $0.name ?? "" }
            .joined(separator: ", ")

    }

    func setupUI()  {
        self.addSubview(movieName)
        self.addSubview(movieBackdropImage)
        self.addSubview(moviePosterImage)
        self.addSubview(infoStackView)
    }

    func configureConstraints()  {
        NSLayoutConstraint.activate([
            movieBackdropImage.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            movieBackdropImage.topAnchor.constraint(equalTo: self.topAnchor),
            movieBackdropImage.widthAnchor
                .constraint(equalTo: self.widthAnchor),
            movieBackdropImage.heightAnchor.constraint(equalToConstant: 210.94),
            moviePosterImage.leadingAnchor
                .constraint(equalTo: self.leadingAnchor, constant: 29),
            moviePosterImage.topAnchor
                .constraint(equalTo: self.topAnchor, constant: 151),
            moviePosterImage.widthAnchor.constraint(equalToConstant: 95),
            moviePosterImage.heightAnchor.constraint(equalToConstant: 120),
            movieName.leadingAnchor
                .constraint(
                    equalTo: moviePosterImage.trailingAnchor,
                    constant: 12
                ),
            movieName.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -29),
            movieName.topAnchor
                .constraint(
                    equalTo: movieBackdropImage.bottomAnchor,
                    constant: 12
                ),
            movieName.bottomAnchor
                .constraint(equalTo: moviePosterImage.bottomAnchor),
            infoStackView.topAnchor
                .constraint(equalTo: movieName.bottomAnchor, constant: 16),
            infoStackView.centerXAnchor
                .constraint(equalTo: self.centerXAnchor),
            infoStackView.bottomAnchor.constraint(equalTo: self.bottomAnchor)

        ])
    }
}
