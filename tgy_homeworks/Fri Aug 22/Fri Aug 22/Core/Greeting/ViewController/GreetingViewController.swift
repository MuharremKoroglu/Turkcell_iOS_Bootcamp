//
//  GreetingViewController.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 26.08.2025.
//

import UIKit

class GreetingViewController: UIViewController {
    
    private let viewModel: UserInformationSharedViewModel

    private let greetingView: GreetingView = GreetingView(
        frame: .zero
    )
    
    init(viewModel: UserInformationSharedViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        navigationItem.backButtonTitle = ""
        
        setUpViews()
        setUpConstraints()
        
        greetingView.delegate = self
    }
    
}

extension GreetingViewController: GreetingViewDelegate {
    
    func didTapLetsStart(_ greetingView: GreetingView) {

        let nextVC = PersonalInformationViewController(viewModel: viewModel)
        navigationController?.pushViewController(nextVC, animated: true)
        
    }
    
}

private extension GreetingViewController {
    
    func setUpViews() {
        
        view.addSubview(greetingView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            greetingView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            greetingView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            greetingView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            greetingView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor)
            
        ])
        
    }
    
}
