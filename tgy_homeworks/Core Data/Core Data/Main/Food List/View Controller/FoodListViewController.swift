//
//  ViewController.swift
//  Core Data
//
//  Created by Muharrem Köroğlu on 24.09.2025.
//

import UIKit

class FoodListViewController: UIViewController {
    
    private lazy var foodListTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(FoodListUITableViewCell.self, forCellReuseIdentifier: FoodListUITableViewCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.isHidden = true
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        return tableView
    }()
    
    private lazy var emptyView: EmptyView = {
        let view = EmptyView(frame: .zero)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.delegate = self
        view.isHidden = false
        return view
    }()
    
    private var foods = [FoodModel]() {
        didSet {
            checkEmptyStateAndToggleViews()
            foodListTableView.reloadData()
        }
    }
    
    private let databaseManager: DatabaseManager
    private let createNewFoodViewController: CreateNewFoodViewController
    
    init(databaseManager: DatabaseManager) {
        self.databaseManager = databaseManager
        self.createNewFoodViewController = CreateNewFoodViewController(databaseManager: databaseManager)
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpViews()
        setUpConstraints()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        loadFoods()
        
    }

}

extension FoodListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        let willDeleteFood = foods[indexPath.row]
        
        databaseManager.delete(food: willDeleteFood) { [weak self] result in
            guard let self else { return }
            
            switch result {
            case .success(_):
                self.loadFoods()
            case .failure(let error):
                AlertManager.shared.presentAlert(on: self, type: .deletingError)
                print("An error occurred while deleting data: \(error)")
            }
            
        }
    }
    
}

extension FoodListViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        foods.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: FoodListUITableViewCell.identifier,
            for: indexPath
        ) as? FoodListUITableViewCell else {
            return UITableViewCell()
        }
        
        cell.configure(with: foods[indexPath.row])
        
        return cell
    }
    
}

extension FoodListViewController: EmptyViewDelegate {
    
    func didTappedStartButton(_ view: EmptyView) {
        
        navigationController?.pushViewController(createNewFoodViewController, animated: true)
        
    }
    
}

private extension FoodListViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        title = "My Food List"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.backButtonTitle = ""
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(
                addButtonTapped
            )
        )
        
    }
    
    func setUpViews() {
        
        view.addSubview(foodListTableView)
        view.addSubview(emptyView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            foodListTableView.topAnchor.constraint(equalTo: view.topAnchor),
            foodListTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            foodListTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            foodListTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            emptyView.topAnchor.constraint(equalTo: view.topAnchor),
            emptyView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptyView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
        ])
        
    }
    
    func loadFoods() {
        
        let result = databaseManager.read()
        
        switch result {
        case .success(let foods):
            
            self.foods = foods
            
        case .failure(let error):
            
            AlertManager.shared.presentAlert(on: self, type: .fetchingError)
            print("An error occurred while fetching data: \(error)")
            
        }
        
    }
    
    func checkEmptyStateAndToggleViews() {
        
        if foods.isEmpty {
            
            foodListTableView.isHidden = true
            navigationItem.rightBarButtonItem?.isHidden = true
            emptyView.isHidden = false
            
        } else {
            
            foodListTableView.isHidden = false
            navigationItem.rightBarButtonItem?.isHidden = false
            emptyView.isHidden = true
            
        }
        
    }
    
    @objc func addButtonTapped() {
                
        navigationController?.pushViewController(createNewFoodViewController, animated: true)
        
    }
    
    
}

