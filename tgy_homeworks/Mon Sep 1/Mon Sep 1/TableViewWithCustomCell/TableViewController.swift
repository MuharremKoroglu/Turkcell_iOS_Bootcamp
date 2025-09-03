//
//  TableViewController.swift
//  Mon Sep 1
//
//  Created by Muharrem Köroğlu on 2.09.2025.
//

import UIKit

class TableViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    let tableView = UITableView()
    let data = ["Apple", "Banana", "Orange", "Pineapple", "Mango", "Strawberry", "Blueberry", "Kiwi", "Lemon", "Grape"]
    let subdata = ["Elma", "Muz", "Portakal", "Ananas", "Mango", "Çilek", "Yaban Mersini", "Kivi", "Limon", "Üzüm"]
    let images = ["🍎", "🍌", "🍊", "🍍", "🥭", "🍓", "🫐", "🥝", "🍋", "🍇"]

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(tableView)
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(TableViewCustomCell.self, forCellReuseIdentifier: TableViewCustomCell.identifier)
        tableView.rowHeight = 60
        
        tableView.delegate = self
        tableView.dataSource = self
        
        setupTableView()
    }
    
    func setupTableView() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("Selected row: \(data[indexPath.row])")
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: TableViewCustomCell.identifier,
            for: indexPath
        ) as? TableViewCustomCell else {
            fatalError("This cell not supported!")
        }
        
        cell.configure(
            title: data[indexPath.row],
            subtitle: subdata[indexPath.row],
            icon: images[indexPath.row],
        
        )
        
        return cell
    }
    

}
