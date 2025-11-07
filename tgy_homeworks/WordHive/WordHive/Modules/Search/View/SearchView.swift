//
//  SearchView.swift
//  WordHive
//
//  Created by Muharrem Köroğlu on 7.11.2025.
//

import UIKit

protocol SearchViewDelegate: AnyObject {
    func didTapSearchButton(word: String)
    func didTapRecentSearchCell(word: String)
}

final class SearchView: UIView {
    
    weak var delegate: SearchViewDelegate?
    
    private let headerBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .softHoney
        view.layer.cornerRadius = 32
        return view
    }()
    
    private let searchTextFieldBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 24
        return view
    }()
    
    private let searchIconImageView: UIImageView = {
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        let iconImage = UIImage(systemName: "magnifyingglass", withConfiguration: iconConfig)
        
        let imageView = UIImageView(image: iconImage)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.tintColor = .gray
        imageView.contentMode = .center
        return imageView
    }()
    
    private lazy var searchTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Search a new word"
        textField.tintColor = .softHoney
        textField.borderStyle = .none
        textField.backgroundColor = .clear
        textField.addTarget(self, action: #selector(didTextFieldChanged), for: .editingChanged)
        return textField
    }()
    
    private lazy var searchStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [searchIconImageView, searchTextField])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center
        return stackView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Recent Searches"
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.textColor = .obsidianGray
        return label
    }()
    
    private lazy var recentSearchesTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(
            RecentSearchesTableViewCell.self,
            forCellReuseIdentifier: RecentSearchesTableViewCell.identifier
        )
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.rowHeight = 70
        tableView.separatorStyle = .none
        return tableView
    }()
    
    private lazy var searchButton: UIButton = {
        var configuration = UIButton.Configuration.filled()
        configuration.baseBackgroundColor = .softHoney
        configuration.baseForegroundColor = .white
        configuration.cornerStyle = .capsule
        
        var container = AttributeContainer()
        container.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        configuration.attributedTitle = AttributedString("Search", attributes: container)
        
        let button = UIButton(configuration: configuration)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.1
        
        button.addTarget(self, action: #selector(searchButtonTapped), for: .touchUpInside)
        button.isEnabled = false
        
        return button
    }()
    
    private var recentSearches: [String] = []
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpGesture()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

extension SearchView {
    
    func configure(with searches: [String]) {
        recentSearches = searches
        recentSearchesTableView.reloadData()
    }
    
}

extension SearchView: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        delegate?.didTapRecentSearchCell(word: recentSearches[indexPath.row])
    }
    
}

extension SearchView: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        recentSearches.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = recentSearchesTableView.dequeueReusableCell(
            withIdentifier: RecentSearchesTableViewCell.identifier,
            for: indexPath
        ) as? RecentSearchesTableViewCell else {
            fatalError(
                "Unable to dequeue RecentSearchesTableViewCell"
            )
        }
        
        cell.configure(with: recentSearches[indexPath.row])
        
        return cell
    }

}
    

private extension SearchView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .porcelainWhite
        
        searchTextFieldBackgroundView.addSubview(searchStackView)
        
        addSubViews(
            headerBackgroundView,
            searchTextFieldBackgroundView,
            titleLabel,
            recentSearchesTableView,
            searchButton
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            headerBackgroundView.topAnchor.constraint(equalTo: topAnchor),
            headerBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            headerBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            headerBackgroundView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.3),
            
            searchTextFieldBackgroundView.centerYAnchor.constraint(equalTo: headerBackgroundView.centerYAnchor, constant: 48),
            searchTextFieldBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            searchTextFieldBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            searchTextFieldBackgroundView.heightAnchor.constraint(equalToConstant: 50),
            
            searchStackView.topAnchor.constraint(equalTo: searchTextFieldBackgroundView.topAnchor, constant: 8),
            searchStackView.bottomAnchor.constraint(equalTo: searchTextFieldBackgroundView.bottomAnchor, constant: -8),
            searchStackView.leadingAnchor.constraint(equalTo: searchTextFieldBackgroundView.leadingAnchor, constant: 16),
            searchStackView.trailingAnchor.constraint(equalTo: searchTextFieldBackgroundView.trailingAnchor, constant: -16),
            
            searchIconImageView.widthAnchor.constraint(equalToConstant: 20),
            searchIconImageView.heightAnchor.constraint(equalToConstant: 20),
            
            titleLabel.topAnchor.constraint(equalTo: headerBackgroundView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            recentSearchesTableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            recentSearchesTableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            recentSearchesTableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            recentSearchesTableView.bottomAnchor.constraint(equalTo: searchButton.topAnchor, constant: -8),
            
            searchButton.bottomAnchor.constraint(equalTo: self.keyboardLayoutGuide.topAnchor, constant: -16),
            searchButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            searchButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            searchButton.heightAnchor.constraint(equalToConstant: 50)

        ])
        
    }
    
    func setUpGesture() {
        
        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        
        tapGesture.cancelsTouchesInView = false
        
        self.addGestureRecognizer(tapGesture)
        
    }
    
    @objc func dismissKeyboard() {
        endEditing(true)
    }
    
    @objc func didTextFieldChanged() {
        
        guard let text = searchTextField.text else {
            return
        }
        
        if text.trimmingCharacters(in: .whitespaces).isEmpty {
            searchButton.isEnabled = false
        } else {
            searchButton.isEnabled = true
        }
        
    }
    
    @objc func searchButtonTapped() {
        guard let word = searchTextField.text else { return }
        
        delegate?.didTapSearchButton(word: word)
        
        searchTextField.text = ""
        searchTextField.resignFirstResponder()
        searchButton.isEnabled = false
    }
    
}
