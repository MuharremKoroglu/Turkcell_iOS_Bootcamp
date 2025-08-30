//
//  WorkoutInformationView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 28.08.2025.
//

import UIKit

class WorkoutInformationView: UIView {
    
    weak var delegate: WorkoutInformationViewDelegate?
    
    private let titleLabel: CustomUILabel = CustomUILabel(
        labelText: "Workout Information",
        labelFont: UIFont.systemFont(ofSize: 22, weight: .bold)
    )
    
    private let subtitleLabel: CustomUILabel = CustomUILabel(
        labelText: "Set your goals and let’s create your perfect plan.",
        labelFont: UIFont.systemFont(ofSize: 15, weight: .bold),
        labelTextColor: .systemGray
    )
    
    private let titleAndSubtitleStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 7
    )
    
    private let goalLabel: CustomUILabel = CustomUILabel(
        labelText: "Goal",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let goalsCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.register(GoalCollectionViewCell.self, forCellWithReuseIdentifier: GoalCollectionViewCell.identifier)
        collectionView.isScrollEnabled = false
        collectionView.backgroundColor = .clear
        return collectionView
    }()
    
    private let daysLabel: CustomUILabel = CustomUILabel(
        labelText: "Workout Days",
        labelFont: UIFont.preferredFont(forTextStyle: .headline)
    )
    
    private let daysScrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.translatesAutoresizingMaskIntoConstraints = false
        scroll.showsHorizontalScrollIndicator = false
        return scroll
    }()
    
    private let daysStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .horizontal,
        componentAlignment: .center,
        componentSpacing: 5,
        componentDistribution: .equalSpacing,
    )
    
    private let workoutDurationLabel: CustomUILabel = CustomUILabel(
        labelText: "Workout Duration",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let workoutDurationValueLabel: CustomUILabel = CustomUILabel(
        labelText: "",
        labelFont: UIFont.preferredFont(forTextStyle: .subheadline),
        labelTextColor: .systemGray
    )
    
    private let workoutDurationValueSlider: UISlider = {
        let slider = UISlider()
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.maximumValue = 60
        slider.minimumValue = 15
        slider.value = 30
        return slider
    }()
    
    private let workoutDurationStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let continueButton: CustomUIButton = {
        let continueButton = CustomUIButton(
            buttonTitle: "Continue 🚀",
            buttonColor: .systemTeal,
        )
        continueButton.isEnabled = false
        return continueButton
    }()
    
    private var selectedGoalIndex: IndexPath?
    private var selectedDays: [String] = []
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        setUpView()
        setUpDaysButtons()
        setUpConstraints()
        
        workoutDurationValueLabel.text = "\(Int(workoutDurationValueSlider.value)) min"
        
        workoutDurationValueSlider.addTarget(
            self,
            action: #selector(sliderValueChanged(_:)),
            for: .valueChanged
        )
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )

        goalsCollectionView.delegate = self
        goalsCollectionView.dataSource = self
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

}

extension WorkoutInformationView: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return GoalType.allCases.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: GoalCollectionViewCell.identifier, for: indexPath) as? GoalCollectionViewCell else {
            return UICollectionViewCell()
        }
        
        let goal = GoalType.allCases[indexPath.row]
        cell.configure(with: goal, selected: selectedGoalIndex == indexPath)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedGoalIndex = indexPath
        collectionView.reloadData()
        updateContinueButtonState()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let bounds = UIScreen.main.bounds
        let availableWidth = bounds.width - 32
        let width = (availableWidth - 16) / 2
        let height = width * 0.73
        
        return CGSize(width: width, height: height)
    }

}

private extension WorkoutInformationView {
    
    func setUpView() {
        
        addSubViews(
            titleAndSubtitleStackView,
            goalLabel,
            goalsCollectionView,
            daysLabel,
            daysScrollView,
            workoutDurationStackView,
            continueButton
        )
        
        titleAndSubtitleStackView.addArrangedSubview(titleLabel)
        titleAndSubtitleStackView.addArrangedSubview(subtitleLabel)
        
        workoutDurationStackView.addArrangedSubview(workoutDurationLabel)
        workoutDurationStackView.addArrangedSubview(workoutDurationValueLabel)
        workoutDurationStackView.addArrangedSubview(workoutDurationValueSlider)
                
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleAndSubtitleStackView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            titleAndSubtitleStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleAndSubtitleStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            goalLabel.topAnchor.constraint(equalTo: titleAndSubtitleStackView.bottomAnchor, constant: 24),
            goalLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            
            goalsCollectionView.topAnchor.constraint(equalTo: goalLabel.bottomAnchor),
            goalsCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            goalsCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            goalsCollectionView.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.4),
            
            daysLabel.topAnchor.constraint(equalTo: goalsCollectionView.bottomAnchor, constant: 24),
            daysLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            
            daysScrollView.topAnchor.constraint(equalTo: daysLabel.bottomAnchor, constant: 12),
            daysScrollView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            daysScrollView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            daysScrollView.heightAnchor.constraint(equalToConstant: 60),
            
            daysStackView.topAnchor.constraint(equalTo: daysScrollView.topAnchor),
            daysStackView.bottomAnchor.constraint(equalTo: daysScrollView.bottomAnchor),
            daysStackView.leadingAnchor.constraint(equalTo: daysScrollView.leadingAnchor),
            daysStackView.trailingAnchor.constraint(equalTo: daysScrollView.trailingAnchor),
            daysStackView.heightAnchor.constraint(equalTo: daysScrollView.heightAnchor),
            
            workoutDurationStackView.topAnchor.constraint(equalTo: daysStackView.bottomAnchor, constant: 24),
            workoutDurationValueSlider.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            workoutDurationValueSlider.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16),
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
            
        ])

    }
    
    func setUpDaysButtons() {
        
        for (index, day) in Constants.weekdays.enumerated() {
            
            let button = CustomUIButton(
                buttonTitle: day,
                buttonColor: .systemBackground,
                buttonTitleColor: .label,
                buttonTitleFont: UIFont.preferredFont(forTextStyle: .callout)
            )
            
            button.layer.cornerRadius = 20
            button.layer.borderWidth = 3
            button.layer.borderColor = UIColor.systemGray4.cgColor
            button.clipsToBounds = true
            button.tag = index
            button.widthAnchor.constraint(equalToConstant: 150).isActive = true
            button.addTarget(self, action: #selector(dayTapped(_:)), for: .touchUpInside)
            
            daysStackView.addArrangedSubview(button)
        }
        
        daysScrollView.addSubview(daysStackView)
    }
    
    func updateContinueButtonState() {
        continueButton.isEnabled = !selectedDays.isEmpty && selectedGoalIndex != nil
    }
    
    @objc func dayTapped(_ sender: UIButton) {
        
        let day = Constants.weekdays[sender.tag]
        
        if selectedDays.contains(day) {
            selectedDays.removeAll { $0 == day }
            sender.backgroundColor = .systemBackground
            sender.layer.borderColor = UIColor.systemGray4.cgColor
        } else {
            selectedDays.append(day)
            sender.backgroundColor = .systemTeal
            sender.layer.borderColor = UIColor.systemTeal.cgColor
        }
        
        updateContinueButtonState()
        
    }
    
    @objc func sliderValueChanged(_ sender: UISlider) {
        
        let step: Float = 15
        let roundedValue = round(sender.value / step) * step
        sender.value = roundedValue
        
        workoutDurationValueLabel.text = "\(Int(sender.value)) min"
    }
    
    @objc func didContinueButtonTapped() {
        
        delegate?.didTapContinueButton(
            workoutGoal: GoalType.allCases[selectedGoalIndex?.row ?? 0],
            workoutDays: selectedDays,
            workoutDuration: Int(workoutDurationValueSlider.value)
        )
        
    }
    
}
