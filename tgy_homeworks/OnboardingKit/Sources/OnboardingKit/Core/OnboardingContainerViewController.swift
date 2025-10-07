//
//  OnboardingPageViewController.swift
//  Generic Onboarding
//
//  Created by Muharrem Köroğlu on 19.09.2025.
//

import UIKit

public protocol OnboardingContainerViewControllerDelegate: AnyObject {
    func onboardingDidFinish(_ controller: OnboardingContainerViewController)
    func onboardingDidSkip(_ controller: OnboardingContainerViewController)
}

public final class OnboardingContainerViewController: UIViewController {
    
    weak public var delegate: OnboardingContainerViewControllerDelegate?
    
    private let pages: [OnboardingPageModel]
    private let theme: OnboardingThemeModel
    
    private var pageViewControllers: [UIViewController] = []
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
        pageControl.pageIndicatorTintColor = theme.pageIndicatorTintColor
        pageControl.currentPageIndicatorTintColor = theme.currentPageIndicatorTintColor
        pageControl.isUserInteractionEnabled = false
        return pageControl
    }()
    
    private lazy var skipButton: UIButton = {
        var config = UIButton.Configuration.plain()
        config.title = theme.skipButtonTitle
        config.baseForegroundColor = theme.skipButtonTitleColor
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(skipTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var continueButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.titleAlignment = .center
        config.baseBackgroundColor = theme.continueButtonBackgroundColor
        config.baseForegroundColor = theme.continueButtonTitleColor
        config.cornerStyle = theme.continueButtonCornerStyle
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var container = incoming
            container.font = self.theme.continueButtonTitleFont
            return container
        }
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)
        return button
    }()
    
    public init(
        pages: [OnboardingPageModel],
        theme: OnboardingThemeModel
    ) {
        self.pages = pages
        self.theme = theme
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpController()
        setUpConstraints()
        setUpPageViewController()
        updateUIForCurrentIndex()

    }

}

extension OnboardingContainerViewController: UIPageViewControllerDelegate {
    
    public func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        
        guard completed,
              let currentVC = pageViewController.viewControllers?.first,
              let index = pageViewControllers.firstIndex(of: currentVC) else {
            return
        }
        
        currentIndex = index
        updateUIForCurrentIndex()

    }
    
}

extension OnboardingContainerViewController: UIPageViewControllerDataSource {
    
    public func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        
        guard let index = pageViewControllers.firstIndex(of: viewController),
              index > 0 else {
            return nil
        }
        
        return pageViewControllers[index - 1]
        
    }
    
    public func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        
        guard let index = pageViewControllers.firstIndex(of: viewController),
              index < pageViewControllers.count - 1 else {
            return nil
        }
        
        return pageViewControllers[index + 1]
    }
    
}


private extension OnboardingContainerViewController {
    
    func setUpController() {
        
        switch theme.backgroundStyle {
        case .color(let color):
            view.backgroundColor = color
        case .gradient(let colors, let start, let end):
            let gradient = CAGradientLayer()
            gradient.colors = colors.map { $0.cgColor }
            gradient.startPoint = start
            gradient.endPoint = end
            gradient.frame = view.bounds
            view.layer.insertSublayer(gradient, at: 0)
        case .image(let image):
            let imageView = UIImageView(image: image)
            imageView.contentMode = .scaleAspectFill
            imageView.frame = view.bounds
            view.insertSubview(imageView, at: 0)
        }
        
        addChild(pageViewController)
        view.addSubview(pageViewController.view)
        pageViewController.didMove(toParent: self)
        
        view.addSubViews(
            pageControl,
            skipButton,
            continueButton
        )
        
    }
    
    func setUpConstraints() {
            
        NSLayoutConstraint.activate([
            
            skipButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            skipButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pageControl.bottomAnchor.constraint(equalTo: continueButton.topAnchor, constant: -20),
            
            continueButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            continueButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            continueButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.45),
            continueButton.heightAnchor.constraint(equalToConstant: 50),
            
        ])
        
    }
    
    func setUpPageViewController() {
        
        pageViewController.delegate = self
        pageViewController.dataSource = self
        
        pageViewControllers = pages.map({ OnboardingPageViewController(page: $0, theme: theme)})
        
        if let firstViewController = pageViewControllers.first {
            
            pageViewController.setViewControllers(
                [firstViewController],
                direction: .forward,
                animated: true
            )
            
        }
        
    }
    
    func updateUIForCurrentIndex() {
        
        pageControl.currentPage = currentIndex
        
        let isLastPage = currentIndex == pageViewControllers.count - 1
        
        let buttonTitle = isLastPage ? theme.finalButtonTitle : theme.continueButtonTitle
        
        UIView.transition(
            with: continueButton,
            duration: theme.skipAndContinueButtonAnimationInterval,
            options: .transitionCrossDissolve
        ) {
            self.continueButton.setTitle(buttonTitle, for: .normal)
        }
        
        UIView.animate(
            withDuration: theme.skipAndContinueButtonAnimationInterval
        ) {
            self.continueButton.setTitle(buttonTitle, for: .normal)
            self.skipButton.alpha = isLastPage ? 0 : 1
        }
                
    }
    
    @objc func skipTapped() {
        delegate?.onboardingDidSkip(self)
    }
    
    @objc func continueTapped() {
        
        if currentIndex < pages.count - 1 {
            
            currentIndex += 1
            
            let nextVC = pageViewControllers[currentIndex]
            
            pageViewController.setViewControllers([nextVC], direction: .forward, animated: true) { _ in
                self.updateUIForCurrentIndex()
            }
            
        } else {
            
            delegate?.onboardingDidFinish(self)
            
        }
        
    }
    
}
