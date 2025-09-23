//
//  ChatsViewController.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class ChatsViewController: UIViewController {
    
	private let viewModel = ChatsViewModel()
    
	private var filteredChats: [Chat] = []
    
	private var currentFilter: FilterType = .all {
		didSet {
			updateFilterButtonStyles()
			applySearchAndFilters()
		}
	}
    
    private let searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        searchBar.placeholder = "Search"
        searchBar.searchBarStyle = .minimal
        return searchBar
    }()
    
	private let allButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.baseBackgroundColor = .systemGray4
        config.baseForegroundColor = .black
        config.cornerStyle = .capsule
        config.title = "All"
        
		let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
		return button
	}()
	
	private let unreadButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.baseBackgroundColor = .systemGray4
        config.baseForegroundColor = .black
        config.cornerStyle = .capsule
        config.title = "Unread"
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
		return button
	}()
	
	private let groupsButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.baseBackgroundColor = .systemGray4
        config.baseForegroundColor = .black
        config.cornerStyle = .capsule
        config.title = "Groups"
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
		return button
	}()
	
	private let filterStack: UIStackView = {
		let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.distribution = .fillEqually
		return stackView
	}()

	private let floatingCreateButton: UIButton = {
		var config = UIButton.Configuration.filled()
		config.baseBackgroundColor = .systemBlue
		config.cornerStyle = .capsule
		config.image = UIImage(systemName: "sparkles")
		config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16)
        
		let button = UIButton(configuration: config)
		button.translatesAutoresizingMaskIntoConstraints = false
		button.layer.shadowColor = UIColor.black.cgColor
		button.layer.shadowOpacity = 0.2
		button.layer.shadowRadius = 6
		button.layer.shadowOffset = CGSize(width: 0, height: 2)
		return button
	}()
    
    private let chatsTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(ChatCell.self, forCellReuseIdentifier: ChatCell.identifier)
        tableView.rowHeight = 76
        return tableView
    }()
	
	override func viewDidLoad() {
		super.viewDidLoad()

        setUpController()
        setUpView()
        setUpConstraints()
		setUpDelegates()
		configureNavButtons()
        setUpActions()
		updateFilterButtonStyles()
        
	}
	
}

extension ChatsViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let chat = filteredChats[indexPath.row]
        let detailVM = ChatDetailViewModel(chat: chat)
        let vc = ChatDetailViewController(viewModel: detailVM)
        navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension ChatsViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredChats.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ChatCell.identifier, for: indexPath) as? ChatCell else {
            return UITableViewCell()
        }
        cell.configure(with: filteredChats[indexPath.row])
        return cell
    }
    
}

extension ChatsViewController: CreateAvatarViewControllerDelegate {
    
    func createAvatarViewController(
        _ controller: CreateAvatarViewController,
        didCreateWithConfig config: AvatarConfig
    ) {
        
        let newChat = Chat(
            id: UUID(),
            title: config.nickname ?? "",
            lastMessagePreview: "New \(config.aiModel) chat ready",
            lastMessageTime: Date(),
            unreadCount: 0
        )
        
        viewModel.addChat(newChat)
        
        applySearchAndFilters()
        
    }
    
}

private extension ChatsViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        title = "Chats"
        navigationItem.largeTitleDisplayMode = .never
        filteredChats = viewModel.chats
        
    }
    
	func setUpView() {
        
        view.addSubview(searchBar)
		view.addSubview(filterStack)
		view.addSubview(chatsTableView)
		view.addSubview(floatingCreateButton)
                        
        filterStack.addArrangedSubview(allButton)
        filterStack.addArrangedSubview(unreadButton)
        filterStack.addArrangedSubview(groupsButton)
        
	}
	
	func setUpConstraints() {
		
		NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
            
            filterStack.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 8),
            filterStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            filterStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
			chatsTableView.topAnchor.constraint(equalTo: filterStack.bottomAnchor, constant: 8),
			chatsTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            chatsTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
			chatsTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
			
			floatingCreateButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
			floatingCreateButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
		])
        
	}
    
    func setUpDelegates() {
        
        chatsTableView.dataSource = self
        chatsTableView.delegate = self
        searchBar.delegate = self
        
    }
    
    func configureNavButtons() {
        
        let leftItem = UIBarButtonItem(
            image: UIImage(
                systemName: "ellipsis"
            ),
            style: .plain,
            target: self,
            action: #selector(
                leftItemTapped
            )
        )
        let rightItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(
                rightItemTapped
            )
        )
        
        navigationItem.leftBarButtonItem = leftItem
        navigationItem.rightBarButtonItem = rightItem
    }
    
    func setUpActions() {
        
        allButton
            .addTarget(
                self,
                action: #selector(
                    allTapped
                ),
                for: .touchUpInside
            )
        unreadButton
            .addTarget(
                self,
                action: #selector(
                    unreadTapped
                ),
                for: .touchUpInside
            )
        groupsButton
            .addTarget(
                self,
                action: #selector(
                    groupsTapped
                ),
                for: .touchUpInside
            )
		floatingCreateButton
			.addTarget(
				self,
				action: #selector(
					createAvatarTapped
				),
				for: .touchUpInside
			)
        
    }
    
    @objc private func leftItemTapped() {}
    
    @objc private func rightItemTapped() {}
    
    @objc private func allTapped() {
		currentFilter = .all
	}
	
	@objc private func unreadTapped() {
		currentFilter = .unread
	}
	
	@objc private func groupsTapped() {
		currentFilter = .groups
	}

	@objc private func createAvatarTapped() {
		let vc = CreateAvatarViewController()
		vc.delegate = self
		let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .automatic
		present(nav, animated: true)
	}
	
	func applySearchAndFilters() {
        
        let query = (searchBar.text ?? "").lowercased()
        
        let base = viewModel.chats.filter { chat in
            if query.isEmpty { return true }
            return chat.title.lowercased().contains(query) || chat.lastMessagePreview.lowercased().contains(query)
        }
        
        switch currentFilter {
        case .unread:
            filteredChats = base.filter { $0.unreadCount > 0 }
        case .groups:
            let groupNames: Set<String> = ["Family", "Office"]
            filteredChats = base.filter { groupNames.contains($0.title) }
        case .all:
            filteredChats = base
        }
        
        chatsTableView.reloadData()
    }
	
    func updateFilterButtonStyles() {
		
		let allButtons: [UIButton] = [allButton, unreadButton, groupsButton]
        
		allButtons.forEach { button in
			var config = button.configuration ?? .filled()
			config.baseBackgroundColor = .systemGray4
			config.baseForegroundColor = .black
			button.configuration = config
		}
		
		let selectedButton: UIButton
        
		switch currentFilter {
		case .all:
			selectedButton = allButton
		case .unread:
			selectedButton = unreadButton
		case .groups:
			selectedButton = groupsButton
		}
        
		var selectedConfig = selectedButton.configuration ?? .filled()
		selectedConfig.baseBackgroundColor = .systemBlue
		selectedConfig.baseForegroundColor = .white
		selectedButton.configuration = selectedConfig
		
    }
}

extension ChatsViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        applySearchAndFilters()
    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.setShowsCancelButton(true, animated: true)
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = nil
        searchBar.resignFirstResponder()
        searchBar.setShowsCancelButton(false, animated: true)
        applySearchAndFilters()
    }
    
}
