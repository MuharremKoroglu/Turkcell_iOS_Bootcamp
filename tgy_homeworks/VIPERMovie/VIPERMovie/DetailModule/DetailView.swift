//
//  DetailView.swift
//  VIPERMovie
//
//  Created by Assistant on 3.10.2025.
//

import UIKit
import VIPERMovieAPI
import SDWebImage

protocol DetailViewControllerProtocol: AnyObject {
    func display(movie: Movie)
}

final class DetailViewController: UIViewController, DetailViewControllerProtocol {
    
    var presenter: DetailPresenterProtocol!
    
    private let scrollView : UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private lazy var contentStackView : UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [posterImageView,titleLabel,ratingLabel,dateLabel,overviewLabel])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        return stackView
    }()
    
    private let posterImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .title2)
        label.numberOfLines = 0
        return label
    }()
    
    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .subheadline)
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .subheadline)
        return label
    }()
    
    private let overviewLabel: UILabel = {
        let label = UILabel()
        label.font = .preferredFont(forTextStyle: .body)
        label.numberOfLines = 0
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        
        presenter.viewDidLoad()
    }

}

extension DetailViewController {
    
    func display(movie: Movie) {
        title = movie.title
        if let path = movie.posterPath {
            posterImageView.sd_setImage(with: URL(string: "https://image.tmdb.org/t/p/w500\(path)"))
        }
        titleLabel.text = movie.title
        if let vote = movie.voteAverage {
            let formatted = String(format: "%.1f", vote)
            ratingLabel.text = "Rating: \(formatted)"
        } else {
            ratingLabel.text = "Rating: -"
        }
        dateLabel.text = "Release: \(movie.releaseDate ?? "-")"
        overviewLabel.text = movie.overview
    }
    
}

private extension DetailViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        
        scrollView.addSubview(contentStackView)
        
        view.addSubview(scrollView)

    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            posterImageView.heightAnchor.constraint(equalTo: posterImageView.widthAnchor, multiplier: 1.5),
            
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentStackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 16),
            contentStackView.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            contentStackView.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            contentStackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -16)
            
        ])
        
    }
    
}


