//
//  TripCardComponentView.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 12.09.2025.
//

import UIKit

final class TripCardComponentView: UIView {
    
    weak var delegate: TripCardComponentViewDelegate?
        
    private let tripTypeSegmented: UISegmentedControl = {
        let control = UISegmentedControl(items: TripType.allCases.map(\.title))
        control.translatesAutoresizingMaskIntoConstraints = false
        control.selectedSegmentIndex = 0
        let font = UIFont.boldSystemFont(ofSize: 14)
        let attributes: [NSAttributedString.Key: Any] = [.font: font]
        control.setTitleTextAttributes(attributes, for: .normal)
        control.setTitleTextAttributes(attributes, for: .selected)
        return control
    }()
    
    private let fromLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "From"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        return label
    }()
    
    private let fromTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Select departure city"
        textField.borderStyle = .roundedRect
        textField.tintColor = .clear
        textField.setIcon(
            icon: UIImage(systemName: "mappin"),
            iconPosition: .left
        )
        return textField
    }()
    
    private let toLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "To"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        return label
    }()
    
    private let toTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Select destination city"
        textField.borderStyle = .roundedRect
        textField.setIcon(
            icon: UIImage(systemName: "mappin"),
            iconPosition: .left
        )
        return textField
    }()
    
    private let cityPicker = UIPickerView()
    
    private let departureAndDestinationStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        return stackView
    }()
    
    private let locationChangerButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        let config = UIImage.SymbolConfiguration(
            pointSize: 26,
            weight: .regular
        )
        let image = UIImage(
            systemName: "arrow.up.arrow.down.square.fill",
            withConfiguration: config
        )
        button.setImage(image, for: .normal)
        return button
    }()
    
    private let locationChangerButtonContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let locationChangerStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fillProportionally
        return stackView
    }()
    
    private let departLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Depart Date"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        return label
    }()
    
    private let departTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Select date"
        textField.borderStyle = .roundedRect
        textField.setIcon(
            icon: UIImage(systemName: "calendar"),
            iconPosition: .left
        )
        return textField
    }()
    
    private let departDateStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 12
        return stack
    }()
    
    private let returnLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Return Date"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.isHidden = true
        return label
    }()
    
    private let returnTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Select date"
        textField.borderStyle = .roundedRect
        textField.setIcon(
            icon: UIImage(systemName: "calendar"),
            iconPosition: .left
        )
        textField.isHidden = true
        return textField
    }()
    
    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .wheels
        picker.minimumDate = Date()
        return picker
    }()
    
    private let returnDateStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 12
        return stack
    }()
    
    private let dateContainerStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.spacing = 12
        stack.distribution = .fillEqually
        return stack
    }()
    
    private let bookNowButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Book Now", for: .normal)
        button.backgroundColor = .customOrange
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = .boldSystemFont(ofSize: 16)
        button.isEnabled = false
        return button
    }()
    
    private let cardStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        return stackView
    }()
    
    private var activeTextField: UITextField?
        
    override init(frame: CGRect) {
        super.init(frame: frame)

        setUpView()
        setUpConstraints()
        configurePickers()
        addActions()
        createKeyboardToolbar()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension TripCardComponentView: UIPickerViewDelegate, UIPickerViewDataSource {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        Constants.cities.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        Constants.cities[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        activeTextField?.text = Constants.cities[row]
        textFieldsDidChange()
    }
    
}

extension TripCardComponentView: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        activeTextField = textField
        
        if activeTextField == fromTextField || activeTextField == toTextField {
            
            let selectedRow = cityPicker.selectedRow(inComponent: 0)
            let selectedCity = Constants.cities[selectedRow]
            activeTextField?.text = selectedCity
            
        } else {
            
            let selectedDate = DateFormatter.departAndReturnDateFormat.string(from: datePicker.date)
            activeTextField?.text = selectedDate
            
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        activeTextField = nil
        textFieldsDidChange()
    }
    
}

private extension TripCardComponentView {
    
    func setUpView() {
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white
        layer.cornerRadius = 16
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.1
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        
        addSubview(cardStackView)
        
        cardStackView.addArrangedSubview(tripTypeSegmented)
        
        departureAndDestinationStackView.addArrangedSubview(fromLabel)
        departureAndDestinationStackView.addArrangedSubview(fromTextField)
        departureAndDestinationStackView.addArrangedSubview(toLabel)
        departureAndDestinationStackView.addArrangedSubview(toTextField)
        
        locationChangerButtonContainerView.addSubview(locationChangerButton)
        
        locationChangerStackView.addArrangedSubview(departureAndDestinationStackView)
        locationChangerStackView.addArrangedSubview(locationChangerButtonContainerView)
        
        cardStackView.addArrangedSubview(locationChangerStackView)
        
        departDateStack.addArrangedSubview(departLabel)
        departDateStack.addArrangedSubview(departTextField)
        returnDateStack.addArrangedSubview(returnLabel)
        returnDateStack.addArrangedSubview(returnTextField)
        
        dateContainerStack.addArrangedSubview(departDateStack)
        dateContainerStack.addArrangedSubview(returnDateStack)
        
        cardStackView.addArrangedSubview(dateContainerStack)
        cardStackView.addArrangedSubview(bookNowButton)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardStackView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            cardStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            cardStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            cardStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            
            locationChangerButtonContainerView.heightAnchor.constraint(equalTo: departureAndDestinationStackView.heightAnchor),
            locationChangerButtonContainerView.widthAnchor.constraint(equalTo: locationChangerButton.widthAnchor),
            locationChangerButton.centerXAnchor.constraint(equalTo: locationChangerButtonContainerView.centerXAnchor),
            locationChangerButton.centerYAnchor.constraint(equalTo: locationChangerButtonContainerView.centerYAnchor, constant: 10),
            
            bookNowButton.heightAnchor.constraint(equalToConstant: 48)
            
        ])
        
    }
    
    func configurePickers() {
        
        cityPicker.dataSource = self
        cityPicker.delegate = self
        
        fromTextField.inputView = cityPicker
        toTextField.inputView = cityPicker
        
        departTextField.inputView = datePicker
        returnTextField.inputView = datePicker
        
        fromTextField.delegate = self
        toTextField.delegate = self
        departTextField.delegate = self
        returnTextField.delegate = self
        
    }
    
    func addActions() {
        
        tripTypeSegmented.addTarget(
            self,
            action: #selector(tripTypeChanged),
            for: .valueChanged
        )
        
        datePicker.addTarget(
            self,
            action: #selector(dateChanged),
            for: .valueChanged
        )
        
        locationChangerButton.addTarget(
            self,
            action: #selector(didLocationChangerButtonTap),
            for: .touchUpInside
        )
        
        bookNowButton.addTarget(
            self,
            action: #selector(didBookNowButtonTap),
            for: .touchUpInside
        )
        
    }
    
    func createKeyboardToolbar() {
        
        let toolBar = UIToolbar()
        toolBar.sizeToFit()
        
        let flexibleSpace = UIBarButtonItem(
            barButtonSystemItem: .flexibleSpace,
            target: nil,
            action: nil
        )
        
        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .plain,
            target: self,
            action: #selector(dismissPicker)
        )
        
        toolBar.setItems([flexibleSpace, doneButton], animated: false)
        
        toolBar.isUserInteractionEnabled = true
        
        fromTextField.inputAccessoryView = toolBar
        toTextField.inputAccessoryView = toolBar
        departTextField.inputAccessoryView = toolBar
        returnTextField.inputAccessoryView = toolBar
        
    }
    
    func textFieldsDidChange() {
        
        let isFromTextFieldEmpty = fromTextField.text?.isEmpty ?? true
        let isToTextFieldEmpty = toTextField.text?.isEmpty ?? true
        let isDepartDateEmpty = departTextField.text?.isEmpty ?? true
        let isReturnDateEmpty = returnTextField.text?.isEmpty ?? true
        
        let areMandatoryFieldsFilled = !isFromTextFieldEmpty && !isToTextFieldEmpty && !isDepartDateEmpty
        
        var shouldEnableButton = areMandatoryFieldsFilled
        
        if tripTypeSegmented.selectedSegmentIndex == 1 {
            shouldEnableButton = shouldEnableButton && !isReturnDateEmpty
        }
        
        bookNowButton.isEnabled = shouldEnableButton
    }
    
    @objc func tripTypeChanged() {
        let isRoundTrip = tripTypeSegmented.selectedSegmentIndex == 1
        returnLabel.isHidden = !isRoundTrip
        returnTextField.isHidden = !isRoundTrip
        textFieldsDidChange()
    }
    
    @objc func dateChanged() {
        guard let textField = activeTextField else { return }
        textField.text = DateFormatter.departAndReturnDateFormat.string(from: datePicker.date)
        textFieldsDidChange()
    }
    
    @objc func dismissPicker() {
        self.endEditing(true)
    }
    
    @objc func didLocationChangerButtonTap() {
        let tempFromTextFieldText = fromTextField.text ?? ""
        fromTextField.text = toTextField.text
        toTextField.text = tempFromTextFieldText
    }
    
    @objc func didBookNowButtonTap() {
        delegate?.didTapBookNowButton(self)
    }
    
}

