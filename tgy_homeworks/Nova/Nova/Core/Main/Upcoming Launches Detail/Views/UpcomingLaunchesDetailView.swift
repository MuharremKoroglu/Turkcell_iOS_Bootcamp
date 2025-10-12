//
//  UpcomingLaunchesDetailView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit

final class UpcomingLaunchesDetailView: UIView {
    
    private let background = BackgroundSharedImageView(frame: .zero)
    
    private let upcomingLaunchDetailTableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .insetGrouped)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 300
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.isHidden = true
        return tableView
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.color = .starGlow
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    private var upcomingLaunchesDetailViewModel: UpcomingLaunchesDetailViewModelProtocol
    
    init(
        frame: CGRect,
        upcomingLaunchesDetailViewModel: UpcomingLaunchesDetailViewModelProtocol
    ) {
        self.upcomingLaunchesDetailViewModel = upcomingLaunchesDetailViewModel
        super.init(frame: frame)
        
        setUpView()
        setUpConstraints()
        setUpDelegates()
        setUpCellRegistration()
        loadData()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

extension UpcomingLaunchesDetailView: UpcomingLaunchesDetailViewModelDelegate {
    
    func didFinishedFetchingData() {
        
        upcomingLaunchDetailTableView.reloadData()
        
        upcomingLaunchDetailTableView.isHidden = false
        
        UIView.animate(withDuration: 0.4) {
            self.upcomingLaunchDetailTableView.alpha = 1
        }
        
    }
    
    func showLoadingView() {
        activityIndicator.startAnimating()
    }
    
    func hideLoadingView() {
        activityIndicator.stopAnimating()
    }
    
    func anErrorOccurred() {
        //TODO: HATA OLDUĞUNDA PLACEHOLDER YERLEŞTİRİLMELİ!!
    }
    
}

extension UpcomingLaunchesDetailView: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        upcomingLaunchesDetailViewModel.numberOfSections()
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        upcomingLaunchesDetailViewModel.titleForHeaderInSection(for: section)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        upcomingLaunchesDetailViewModel.numberOfRowsInSection()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let sectionType = UpcomingLaunchDetailSectionType(rawValue: indexPath.section) else {
            return UITableViewCell()
        }
        
        switch sectionType {
        case .overview:
            return self.configureCell(
                OverviewSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.overViewSectionDataSource(),
                for: indexPath
            )
        default:
            return UITableViewCell()
        }
    }

}


private extension UpcomingLaunchesDetailView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubViews(
            background,
            upcomingLaunchDetailTableView,
            activityIndicator
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            background.topAnchor.constraint(equalTo: topAnchor),
            background.leadingAnchor.constraint(equalTo: leadingAnchor),
            background.trailingAnchor.constraint(equalTo: trailingAnchor),
            background.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            upcomingLaunchDetailTableView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 16),
            upcomingLaunchDetailTableView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            upcomingLaunchDetailTableView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            upcomingLaunchDetailTableView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)

            
        ])
        
    }
    
    func setUpDelegates() {
        
        upcomingLaunchDetailTableView.dataSource = self
        upcomingLaunchesDetailViewModel.delegate = self
        
    }
    
    func setUpCellRegistration() {
        
        upcomingLaunchDetailTableView.register(
            OverviewSectionTableViewCell.self,
            forCellReuseIdentifier: OverviewSectionTableViewCell.identifier
        )
        
    }
    
    func configureCell<T: TableViewSectionSharedProtocol>(
        _ cellType: T.Type,
        with item: Decodable,
        for indexPath: IndexPath
    ) -> T {
        
        guard let cell = upcomingLaunchDetailTableView.dequeueReusableCell(
            withIdentifier: cellType.identifier,
            for: indexPath
        ) as? T else {
            fatalError("Unable to dequeu \(cellType)")
        }
        
        cell.configure(with: item)
        
        return cell
        
    }
    
    func loadData() {
        
        Task {
            await upcomingLaunchesDetailViewModel.fetchData()
        }
        
    }
    
}
