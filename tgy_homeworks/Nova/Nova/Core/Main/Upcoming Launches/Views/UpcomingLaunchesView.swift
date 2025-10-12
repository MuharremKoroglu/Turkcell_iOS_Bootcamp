//
//  UpcomingLaunchesView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit

protocol UpcomingLaunchesViewDelegate: AnyObject {
    func didTappedUpcomingLaunch(with launchID: String)
}

final class UpcomingLaunchesView: UIView {
    
    weak var delegate: UpcomingLaunchesViewDelegate?

    private let background = BackgroundSharedImageView(frame: .zero)
    
    private let viewTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Upcoming Launches"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.textAlignment = .left
        return label
    }()
    
    private lazy var upcomingLaunchesTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(UpcomingLaunchesTableViewCell.self, forCellReuseIdentifier: UpcomingLaunchesTableViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 200
        return tableView
    }()
    
    private let upcomingLaunchesViewModel: UpcomingLaunchesViewModelProtocol
    
    init(
        frame: CGRect,
        upcomingLaunchesViewModel: UpcomingLaunchesViewModelProtocol
    ) {
        self.upcomingLaunchesViewModel = upcomingLaunchesViewModel
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension UpcomingLaunchesView: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        guard let selectedLaunch = upcomingLaunchesViewModel.upcomingLaunchCellItem(for:indexPath.row),
              let selectedLaunchID = selectedLaunch.id else {
            return
        }
        
        delegate?.didTappedUpcomingLaunch(with: selectedLaunchID)
        
    }
    
}

extension UpcomingLaunchesView: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        upcomingLaunchesViewModel.numberOfRowsInSection()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: UpcomingLaunchesTableViewCell.identifier,
            for: indexPath
        ) as? UpcomingLaunchesTableViewCell else {
            return UITableViewCell()
        }
        
        let upcomingLaunchItem = upcomingLaunchesViewModel.upcomingLaunchCellItem(for: indexPath.row)
        
        cell.configure(with: upcomingLaunchItem)
        
        return cell
        
    }
    
}

private extension UpcomingLaunchesView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubViews(
            background,
            viewTitleLabel,
            upcomingLaunchesTableView
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            background.topAnchor.constraint(equalTo: topAnchor),
            background.leadingAnchor.constraint(equalTo: leadingAnchor),
            background.trailingAnchor.constraint(equalTo: trailingAnchor),
            background.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            viewTitleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 4),
            viewTitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            
            upcomingLaunchesTableView.topAnchor.constraint(equalTo: viewTitleLabel.bottomAnchor, constant: 16),
            upcomingLaunchesTableView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            upcomingLaunchesTableView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            upcomingLaunchesTableView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),
            
            
        ])
        
    }
    
}
