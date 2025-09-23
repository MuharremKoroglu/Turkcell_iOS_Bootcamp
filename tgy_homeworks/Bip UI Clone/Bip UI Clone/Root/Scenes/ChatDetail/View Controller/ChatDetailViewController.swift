//
//  ChatDetailViewController.swift
//  Bip UI Clone
//
//  Created by Assistant on 22.09.2025.
//

import UIKit

final class ChatDetailViewController: UIViewController {
    
	private let viewModel: ChatDetailViewModel
	
	private let inputStackView: UIStackView = {
		let stack = UIStackView()
		stack.translatesAutoresizingMaskIntoConstraints = false
		stack.axis = .horizontal
		stack.spacing = 8
		stack.alignment = .center
		stack.layoutMargins = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
		stack.isLayoutMarginsRelativeArrangement = true
		return stack
	}()
	
	private let messageTextField: UITextField = {
		let textField = UITextField()
		textField.translatesAutoresizingMaskIntoConstraints = false
		textField.placeholder = "Message"
		textField.backgroundColor = .systemGray5
		textField.layer.cornerRadius = 16
		textField.clipsToBounds = true
		textField.returnKeyType = .send
		let leftPadding = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 1))
		textField.leftView = leftPadding
		textField.leftViewMode = .always
		return textField
	}()
	
	private let sendButton: UIButton = {
		var config = UIButton.Configuration.plain()
		config.image = UIImage(systemName: "paperplane.fill")
		config.imagePlacement = .top
		config.baseForegroundColor = .systemBlue
		config.contentInsets = NSDirectionalEdgeInsets(top: 6, leading: 6, bottom: 6, trailing: 6)
		let button = UIButton(configuration: config)
		button.translatesAutoresizingMaskIntoConstraints = false
		button.tintColor = .systemBlue
		return button
	}()
    	
    private let chatsDetailTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .systemBackground
        tableView.register(MessageBubbleCell.self, forCellReuseIdentifier: MessageBubbleCell.identifier)
        tableView.estimatedRowHeight = 44
        tableView.rowHeight = UITableView.automaticDimension
        return tableView
    }()
	
	init(viewModel: ChatDetailViewModel) {
		self.viewModel = viewModel
		super.init(nibName: nil, bundle: nil)
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
        
        setUpController()
        setUpView()
        setUpConstraints()
        setUpDelegates()
		setUpActions()
		
	}
	

}

private extension ChatDetailViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        title = viewModel.chat.title
    }
    
    func setUpView() {
        
        view.addSubview(chatsDetailTableView)
		view.addSubview(inputStackView)
        
		inputStackView.addArrangedSubview(messageTextField)
		inputStackView.addArrangedSubview(sendButton)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            chatsDetailTableView.topAnchor.constraint(equalTo: view.topAnchor),
            chatsDetailTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            chatsDetailTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
			chatsDetailTableView.bottomAnchor.constraint(equalTo: inputStackView.topAnchor),
            
			inputStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
			inputStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
			inputStackView.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),
			inputStackView.heightAnchor.constraint(equalToConstant: 60),
            
			sendButton.widthAnchor.constraint(equalToConstant: 44),
			sendButton.heightAnchor.constraint(equalToConstant: 44),
			
            messageTextField.heightAnchor.constraint(equalToConstant: 36)
        ])
        
        
        messageTextField.setContentHuggingPriority(.defaultLow, for: .horizontal)
        sendButton.setContentHuggingPriority(.required, for: .horizontal)
        
    }
    
    func setUpDelegates() {
        
        chatsDetailTableView.dataSource = self
        chatsDetailTableView.delegate = self
        messageTextField.delegate = self
        
    }

	func setUpActions() {
		sendButton.addTarget(self, action: #selector(sendButtonTapped), for: .touchUpInside)
	}

	@objc private func sendButtonTapped() {
		let text = messageTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
		guard !text.isEmpty else { return }
		viewModel.addOutgoingMessage(text: text)
		messageTextField.text = nil
		chatsDetailTableView.reloadData()
		scrollToBottom(animated: true)
	}

	func scrollToBottom(animated: Bool) {
		let rows = viewModel.messagesCount
		guard rows > 0 else { return }
		let indexPath = IndexPath(row: rows - 1, section: 0)
		chatsDetailTableView.scrollToRow(at: indexPath, at: .bottom, animated: animated)
	}
    
    
}

extension ChatDetailViewController: UITableViewDelegate {
    
    //
}

extension ChatDetailViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.messagesCount
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: MessageBubbleCell.identifier, for: indexPath) as? MessageBubbleCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.message(at: indexPath.row))
        return cell
    }
    
}

extension ChatDetailViewController: UITextFieldDelegate {
    
	func textFieldShouldReturn(_ textField: UITextField) -> Bool {
		sendButtonTapped()
		return true
	}
    
}
