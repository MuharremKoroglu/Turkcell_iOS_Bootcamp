//
//  OnboardingPageViewController.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 19.09.2025.
//

import UIKit

protocol OnboardingContainerViewControllerDelegate: AnyObject {
    func onboardingDidFinish(_ controller: OnboardingContainerViewController)
    func onboardingDidSkip(_ controller: OnboardingContainerViewController)
}

class OnboardingContainerViewController: UIViewController {
    
    weak var delegate: OnboardingContainerViewControllerDelegate?
    
    private let pages: [OnboardingPageModel]
    private let theme: OnboardingThemeModel
    private var currentIndex = 0
    
    private lazy var pageViewController: UIPageViewController = {
        let pageViewController = UIPageViewController(
            transitionStyle: .scroll,
            navigationOrientation: .horizontal
        )
        return pageViewController
    }()
    
    private lazy var pageControl: UIPageControl = {
        let pageControl = UIPageControl()
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        pageControl.numberOfPages = pages.count
        pageControl.currentPage = 0
        pageControl.pageIndicatorTintColor = theme.pageIndicatorTintColor
        pageControl.currentPageIndicatorTintColor = theme.currentPageIndicatorTintColor
        return pageControl
    }()
    
    private lazy var skipButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle(theme.skipButtonTitle, for: .normal)
        return button
    }()
    
    private lazy var continueButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = theme.buttonBackgroundColor
        button.setTitleColor(theme.buttonTextColor, for: .normal)
        button.layer.cornerRadius = 12
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    init(pages: [OnboardingPageModel], theme: OnboardingThemeModel) {
        self.pages = pages
        self.theme = theme
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        setUpPageViewController()
        updateUI(for: currentIndex)

    }

}

extension OnboardingContainerViewController: UIPageViewControllerDataSource {
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        createPageViewController(currentIndex - 1)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        createPageViewController(currentIndex + 1)
    }
    
}


private extension OnboardingContainerViewController {
    
    func setUpController() {
        
        view.backgroundColor = .systemBackground
        
        addChild(pageViewController)
        pageViewController.didMove(toParent: self)
        
        view.addSubViews(
            pageViewController.view,
            pageControl,
            skipButton,
            continueButton
        )
        
    }
    
    func setUpConstraints() {
            
        NSLayoutConstraint.activate([
            
            skipButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            skipButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            pageControl.bottomAnchor.constraint(equalTo: continueButton.topAnchor, constant: -12),
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            continueButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            continueButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            continueButton.widthAnchor.constraint(equalToConstant: 200),
            continueButton.heightAnchor.constraint(equalToConstant: 44),
            
        ])
        
    }
    
    func setUpPageViewController() {
        
        pageViewController.dataSource = self
        
        if let firstViewController = createPageViewController(0) {
            
            pageViewController.setViewControllers([firstViewController], direction: .forward, animated: true)
            
        }
        
    }
    
    func createPageViewController(_ index: Int) -> UIViewController? {
        
        guard index >= 0, index < pages.count else { return nil }
        
        return OnboardingPageViewController(page: pages[index], theme: theme)
        
    }
    
    func updateUI(for index: Int) {
        pageControl.currentPage = index
        
        let isLastPage = index == pages.count - 1
        
        let buttonTitle = isLastPage ? theme.finalButtonTitle : theme.continueButtonTitle
        continueButton.setTitle(buttonTitle, for: .normal)
        
        UIView.animate(withDuration: theme.skipButtonDisappearAnimationInterval) {
            self.skipButton.alpha = isLastPage ? 0 : 1
        }
        
        skipButton.isEnabled = !isLastPage
        
    }
    
    @objc private func skipTapped() {
        delegate?.onboardingDidSkip(self)
    }
    
    @objc private func continueTapped() {
        
        if currentIndex < pages.count - 1 {
            
            currentIndex += 1
            
            if let vc = createPageViewController(currentIndex) {
                pageViewController.setViewControllers([vc], direction: .forward, animated: true)
                updateUI(for: currentIndex)
            }
            
        } else {
            
            delegate?.onboardingDidFinish(self)
            
        }
        
    }
    
}
