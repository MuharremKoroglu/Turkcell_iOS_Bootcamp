//
//  UpcomingLaunchesDetailView.swift
//  Nova
//
//  Created by Muharrem Köroğlu on 12.10.2025.
//

import UIKit

final class UpcomingLaunchesDetailView: UIView {
    
    private let background = BackgroundSharedImageView(frame: .zero)
    
    private let emptyView = EmptySharedView(frame: .zero)

    private let upcomingLaunchDetailTableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .insetGrouped)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.rowHeight = UITableView.automaticDimension
        tableView.showsVerticalScrollIndicator = false
        tableView.estimatedRowHeight = 300
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.isHidden = true
        tableView.alpha = 0
        return tableView
    }()
    
    private let activityIndicator = LoadingSharedView(frame: .zero)
    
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
        
        emptyView.isHidden = false
        
        UIView.animate(withDuration: 0.4) {
            self.emptyView.alpha = 1
        }
        
    }
    
}

extension UpcomingLaunchesDetailView: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        upcomingLaunchesDetailViewModel.heightForHeaderInSection(for: section)
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        guard let title = upcomingLaunchesDetailViewModel.titleForHeaderInSection(for: section) else {
            return nil
        }
        
        guard let header = tableView.dequeueReusableHeaderFooterView(
            withIdentifier: UpcomingLaunchTableViewHeaderView.identifier
        ) as? UpcomingLaunchTableViewHeaderView else {
            return nil
        }
        
        header.configure(with: title)
        
        return header
        
    }
    
}

extension UpcomingLaunchesDetailView: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        upcomingLaunchesDetailViewModel.numberOfSections()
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
        case .provider:
            return self.configureCell(
                ProviderSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.providerSectionDataSource(),
                for: indexPath
            )
        case .rocket:
            return self.configureCell(
                RocketSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.rocketSectionDataSource(),
                for: indexPath
            )
        case .mission:
            return self.configureCell(
                MissionSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.missionSectionDataSource(),
                for: indexPath
            )
        case .pad:
            return self.configureCell(
                PadSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.padSectionDataSource(),
                for: indexPath
            )
        case .program:
            return self.configureCell(
                ProgramSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.programSectionDataSource(),
                for: indexPath
            )
        case .missionPatch:
            return self.configureCell(
                MissionPatchSectionTableViewCell.self,
                with: upcomingLaunchesDetailViewModel.missionPatchSectionDataSource(),
                for: indexPath
            )
        }
    }

}


private extension UpcomingLaunchesDetailView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        
        addSubViews(
            background,
            emptyView,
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
            
            emptyView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            emptyView.leadingAnchor.constraint(equalTo: leadingAnchor),
            emptyView.trailingAnchor.constraint(equalTo: trailingAnchor),
            emptyView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            upcomingLaunchDetailTableView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            upcomingLaunchDetailTableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            upcomingLaunchDetailTableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            upcomingLaunchDetailTableView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)

        ])
        
    }
    
    func setUpDelegates() {
        
        upcomingLaunchDetailTableView.delegate = self
        upcomingLaunchDetailTableView.dataSource = self
        upcomingLaunchesDetailViewModel.delegate = self
        
    }
    
    func setUpCellRegistration() {
        
        upcomingLaunchDetailTableView.register(
            UpcomingLaunchTableViewHeaderView.self,
            forHeaderFooterViewReuseIdentifier: UpcomingLaunchTableViewHeaderView.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            OverviewSectionTableViewCell.self,
            forCellReuseIdentifier: OverviewSectionTableViewCell.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            ProviderSectionTableViewCell.self,
            forCellReuseIdentifier: ProviderSectionTableViewCell.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            RocketSectionTableViewCell.self,
            forCellReuseIdentifier: RocketSectionTableViewCell.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            MissionSectionTableViewCell.self,
            forCellReuseIdentifier: MissionSectionTableViewCell.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            PadSectionTableViewCell.self,
            forCellReuseIdentifier: PadSectionTableViewCell.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            ProgramSectionTableViewCell.self,
            forCellReuseIdentifier: ProgramSectionTableViewCell.identifier
        )
        
        upcomingLaunchDetailTableView.register(
            MissionPatchSectionTableViewCell.self,
            forCellReuseIdentifier: MissionPatchSectionTableViewCell.identifier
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
