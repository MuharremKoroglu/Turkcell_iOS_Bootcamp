//
//  PhysicalInformationView.swift
//  Fri Aug 22
//
//  Created by Muharrem Köroğlu on 27.08.2025.
//

import UIKit

class PhysicalInformationView: UIView {
    
    weak var delegate: PhysicalInformationViewDelegate?
    
    private let titleLabel: CustomUILabel = CustomUILabel(
        labelText: "Physical Information",
        labelFont: UIFont.systemFont(ofSize: 22, weight: .bold)
    )
    
    private let subtitleLabel: CustomUILabel = CustomUILabel(
        labelText: "Your fitness starts with knowing your body.",
        labelFont: UIFont.systemFont(ofSize: 15, weight: .bold),
        labelTextColor: .systemGray
    )
    
    private let titleAndSubtitleStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 7
    )
    
    private let heightLabel: CustomUILabel = CustomUILabel(
        labelText: "Height",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let heightValueLabel: CustomUILabel = CustomUILabel(
        labelText: "",
        labelFont: UIFont.preferredFont(forTextStyle: .subheadline),
        labelTextColor: .systemGray
    )
    
    private let heightValueSlider: UISlider = {
        let slider = UISlider()
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.maximumValue = 230
        slider.minimumValue = 100
        slider.value = 170
        return slider
    }()
    
    private let heightStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let weightLabel: CustomUILabel = CustomUILabel(
        labelText: "Weight",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let weightValueLabel: CustomUILabel = CustomUILabel(
        labelText: "",
        labelFont: UIFont.preferredFont(forTextStyle: .subheadline),
        labelTextColor: .systemGray
    )
    
    private let weightValueSlider: UISlider = {
        let slider = UISlider()
        slider.translatesAutoresizingMaskIntoConstraints = false
        slider.maximumValue = 200
        slider.minimumValue = 40
        slider.value = 70
        return slider
    }()
    
    private let weightStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let bloodLabel: CustomUILabel = CustomUILabel(
        labelText: "Blood Type",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let antigenTextField: CustomUITextField = CustomUITextField()
    
    private let rhFactorTextField: CustomUITextField = CustomUITextField()
    
    private let antigenTypePicker: UIPickerView = {
        let picker = UIPickerView()
        picker.translatesAutoresizingMaskIntoConstraints = false
        return picker
    }()
    
    private let rhFactorTypePicker: UIPickerView = {
        let picker = UIPickerView()
        picker.translatesAutoresizingMaskIntoConstraints = false
        return picker
    }()
    
    private let bloodTypeTextFieldsStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .horizontal,
        componentAlignment: .fill,
        componentSpacing: 16,
        componentDistribution: .fillEqually
    )
        
    private let bloodTypeStackView: CustomUIStackView = CustomUIStackView(
        stackAxis: .vertical,
        componentAlignment: .leading,
        componentSpacing: 15
    )
    
    private let medicalHistoryLabel: CustomUILabel = CustomUILabel(
        labelText: "Medical History",
        labelFont: UIFont.preferredFont(forTextStyle: .headline),
    )
    
    private let medicalHistoryTextView: CustomUITextView = CustomUITextView()
    
    private let continueButton: CustomUIButton = {
        let continueButton = CustomUIButton(
            buttonTitle: "Continue 🚀",
            buttonColor: .systemTeal,
        )
        continueButton.isEnabled = false
        return continueButton
    }()
    
    private let textViewGuide = UILayoutGuide()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        setUpView()
        setUpConstraints()
        createKeyboardToolbar()
        
        heightValueLabel.text = "\(Int(heightValueSlider.value)) cm"
        weightValueLabel.text = "\(Int(weightValueSlider.value)) cm"
        
        heightValueSlider.addTarget(
            self,
            action: #selector(heightSliderChanged),
            for: .valueChanged
        )
        weightValueSlider.addTarget(
            self,
            action: #selector(weightSliderChanged),
            for: .valueChanged
        )
        
        continueButton.addTarget(
            self,
            action: #selector(didContinueButtonTapped),
            for: .touchUpInside
        )
        
        antigenTypePicker.delegate = self
        antigenTypePicker.dataSource = self
        rhFactorTypePicker.delegate = self
        rhFactorTypePicker.dataSource = self
        medicalHistoryTextView.delegate = self
        
        antigenTextField.inputView = antigenTypePicker
        rhFactorTextField.inputView = rhFactorTypePicker
        
        antigenTextField.text = AntigenType.allCases.first?.antigenTitle
        rhFactorTextField.text = RhFactorType.allCases.first?.rhFactorTitle
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

extension PhysicalInformationView: UIPickerViewDelegate, UIPickerViewDataSource {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return pickerView == antigenTypePicker ? AntigenType.allCases.count : RhFactorType.allCases.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return pickerView == antigenTypePicker ? AntigenType.allCases[row].antigenTitle : RhFactorType.allCases[row].rhFactorTitle
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == antigenTypePicker {
            antigenTextField.text = AntigenType.allCases[row].antigenTitle
        } else {
            rhFactorTextField.text = RhFactorType.allCases[row].rhFactorTitle
        }
    }
    
}

extension PhysicalInformationView: UITextViewDelegate {
    
    func textViewDidChange(_ textView: UITextView) {
        continueButton.isEnabled = !(medicalHistoryTextView.text.isEmpty)
    }
    
}

private extension PhysicalInformationView {
    
    func setUpView() {
        
        addLayoutGuide(textViewGuide)
                
        addSubViews(
            titleAndSubtitleStackView,
            heightStackView,
            weightStackView,
            bloodTypeStackView,
            medicalHistoryLabel,
            medicalHistoryTextView,
            continueButton
        )
        
        titleAndSubtitleStackView.addArrangedSubview(titleLabel)
        titleAndSubtitleStackView.addArrangedSubview(subtitleLabel)
        
        heightStackView.addArrangedSubview(heightLabel)
        heightStackView.addArrangedSubview(heightValueLabel)
        heightStackView.addArrangedSubview(heightValueSlider)
        
        weightStackView.addArrangedSubview(weightLabel)
        weightStackView.addArrangedSubview(weightValueLabel)
        weightStackView.addArrangedSubview(weightValueSlider)
        
        bloodTypeTextFieldsStackView.addArrangedSubview(antigenTextField)
        bloodTypeTextFieldsStackView.addArrangedSubview(rhFactorTextField)

        bloodTypeStackView.addArrangedSubview(bloodLabel)
        bloodTypeStackView.addArrangedSubview(bloodTypeTextFieldsStackView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            titleAndSubtitleStackView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            titleAndSubtitleStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            titleAndSubtitleStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            heightStackView.topAnchor.constraint(equalTo: titleAndSubtitleStackView.bottomAnchor, constant: 24),
            heightValueSlider.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            heightValueSlider.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            weightStackView.topAnchor.constraint(equalTo: heightStackView.bottomAnchor, constant: 24),
            weightValueSlider.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            weightValueSlider.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            bloodTypeStackView.topAnchor.constraint(equalTo: weightStackView.bottomAnchor, constant: 16),
            antigenTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            antigenTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            rhFactorTextField.heightAnchor.constraint(greaterThanOrEqualToConstant: 50),
            rhFactorTextField.heightAnchor.constraint(lessThanOrEqualToConstant: 60),
            antigenTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            rhFactorTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            medicalHistoryLabel.topAnchor.constraint(equalTo: bloodTypeStackView.bottomAnchor, constant: 24),
            medicalHistoryLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            
            textViewGuide.topAnchor.constraint(equalTo: medicalHistoryLabel.bottomAnchor, constant: 15),
            textViewGuide.bottomAnchor.constraint(equalTo: continueButton.topAnchor, constant: -15),
            
            medicalHistoryTextView.centerYAnchor.constraint(equalTo: textViewGuide.centerYAnchor),
            medicalHistoryTextView.heightAnchor.constraint(equalTo: textViewGuide.heightAnchor),
            medicalHistoryTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            medicalHistoryTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            continueButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16),
            continueButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            continueButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
            
        ])
        
    }
    
    func createKeyboardToolbar() {
        
        let toolBar = UIToolbar()
        toolBar.sizeToFit()
        
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(dismissPicker))
        toolBar.setItems([flexibleSpace, doneButton], animated: false)
        
        toolBar.isUserInteractionEnabled = true
        
        antigenTextField.inputAccessoryView = toolBar
        rhFactorTextField.inputAccessoryView = toolBar
        
    }
    
    @objc func dismissPicker() {
        self.endEditing(true)
    }
    
    @objc func heightSliderChanged(_ sender: UISlider) {
        heightValueLabel.text = "\(Int(sender.value)) cm"
    }
    
    @objc func weightSliderChanged(_ sender: UISlider) {
        weightValueLabel.text = "\(Int(sender.value)) kg"
    }
    
    @objc func didContinueButtonTapped() {
        
        delegate?.didTapContinueButton(
            height: Int(heightValueSlider.value),
            weight: Int(weightValueSlider.value),
            antigenType: AntigenType.allCases[antigenTypePicker.selectedRow(inComponent: 0)],
            rhFactor: RhFactorType.allCases[rhFactorTypePicker.selectedRow(inComponent: 0)],
            medicalHistory: medicalHistoryTextView.text
        )
        
    }
    
}
