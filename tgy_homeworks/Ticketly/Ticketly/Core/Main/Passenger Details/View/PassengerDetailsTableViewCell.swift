//
//  PassengerDetailsTableViewCell.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import UIKit

protocol PassengerDetailsTableViewCellDelegate: AnyObject {
    func didUpdatePassengerDetails(
        _ cell: PassengerDetailsTableViewCell,
        passenger: PassengerModel?,
        isValid: Bool
    )
}

class PassengerDetailsTableViewCell: UITableViewCell {
    
    static let identifier = "PassengerDetailsTableViewCell"
    
    weak var delegate: PassengerDetailsTableViewCellDelegate?
    
    private let cardView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 20
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: 8)
        view.layer.shadowRadius = 20
        return view
    }()
    
    private let headerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .accent.withAlphaComponent(0.08)
        view.layer.cornerRadius = 16
        return view
    }()
    
    private let seatIconView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .accent
        view.layer.cornerRadius = 18
        return view
    }()
    
    private let seatIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "bus")
        imageView.tintColor = .white
        return imageView
    }()
    
    private let cardTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .accent
        return label
    }()
    
    private let seatSubtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Please fill passenger information"
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .systemGray
        return label
    }()
    
    private let formStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let nameAndSurnameStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 12
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let nameContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let surnameContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Name"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let nameTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Enter name"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        return textField
    }()
    
    private let surnameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Surname"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let surnameTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Enter surname"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        return textField
    }()
    
    private let birthDateContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let genderContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let birthDateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Birth Date"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let birthDateTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "DD/MM/YYYY"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        textField.tintColor = .clear
        return textField
    }()
    
    private let genderLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Gender"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let genderTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Select gender"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        textField.tintColor = .clear
        return textField
    }()
    
    private let birthDateAndGenderStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 12
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let idNumberContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let phoneContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let idNumberLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "ID Number"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let idNumberTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Enter ID number"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        return textField
    }()
    
    private let phoneLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Phone Number"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let phoneTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Enter phone"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        return textField
    }()
    
    private let idNumberAndPhoneStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 12
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private let emailContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let emailLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Email Address"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .darkGray
        return label
    }()
    
    private let emailTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Enter email address"
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.layer.cornerRadius = 12
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6.withAlphaComponent(0.85)
        return textField
    }()
    
    private let birthDatePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .wheels
        picker.maximumDate = Date()
        return picker
    }()
    
    private let genderPicker: UIPickerView = {
        let picker = UIPickerView()
        return picker
    }()
    
    private var activeTextField: UITextField?
    private let genders = GenderType.allCases
    private var seatInformation: SeatModel?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        setUpCell()
        setUpConstraints()
        configurePickers()
        addActions()
        createKeyboardToolbar()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension PassengerDetailsTableViewCell {
    
    func configure(with seat: SeatModel) {
        
        cardTitleLabel.text = "Seat \(seat.number)"
        self.seatInformation = seat
        
    }
    
}

extension PassengerDetailsTableViewCell: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        activeTextField = textField
        
        if textField == birthDateTextField {
            
            let formattedDate = DateFormatter.shortFormatDate.string(from: birthDatePicker.date)
            birthDateTextField.text = formattedDate
            
        } else if textField == genderTextField {
            
            genderTextField.text = genders[genderPicker.selectedRow(inComponent: 0)].title
            
        }
        
    }
    
}

extension PassengerDetailsTableViewCell: UIPickerViewDelegate, UIPickerViewDataSource {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return genders.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return genders[row].title
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        genderTextField.text = genders[row].title
    }
    
}

private extension PassengerDetailsTableViewCell {
    
    func setUpCell() {
        
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.addSubViews(
            cardView
        )
        
        cardView.addSubViews(
            headerView,
            formStackView
        )
        
        headerView.addSubViews(
            seatIconView,
            cardTitleLabel,
            seatSubtitleLabel
        )
        
        seatIconView.addSubview(seatIconImageView)
        
        nameContainerView.addSubViews(
            nameLabel,
            nameTextField
        )
        
        surnameContainerView.addSubViews(
            surnameLabel,
            surnameTextField
        )
        
        birthDateContainerView.addSubViews(
            birthDateLabel,
            birthDateTextField
        )
        
        genderContainerView.addSubViews(
            genderLabel,
            genderTextField
        )
        
        idNumberContainerView.addSubViews(
            idNumberLabel,
            idNumberTextField
        )
        
        phoneContainerView.addSubViews(
            phoneLabel,
            phoneTextField
        )
        
        emailContainerView.addSubViews(
            emailLabel,
            emailTextField
        )
        
        nameAndSurnameStackView.addArrangedSubview(nameContainerView)
        nameAndSurnameStackView.addArrangedSubview(surnameContainerView)
        
        birthDateAndGenderStackView.addArrangedSubview(birthDateContainerView)
        birthDateAndGenderStackView.addArrangedSubview(genderContainerView)
        
        idNumberAndPhoneStackView.addArrangedSubview(idNumberContainerView)
        idNumberAndPhoneStackView.addArrangedSubview(phoneContainerView)
        
        formStackView.addArrangedSubview(nameAndSurnameStackView)
        formStackView.addArrangedSubview(birthDateAndGenderStackView)
        formStackView.addArrangedSubview(idNumberAndPhoneStackView)
        formStackView.addArrangedSubview(emailContainerView)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            
            headerView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            headerView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            headerView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            headerView.heightAnchor.constraint(equalToConstant: 70),
            
            seatIconView.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            seatIconView.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            seatIconView.widthAnchor.constraint(equalToConstant: 36),
            seatIconView.heightAnchor.constraint(equalToConstant: 36),
            
            seatIconImageView.centerXAnchor.constraint(equalTo: seatIconView.centerXAnchor),
            seatIconImageView.centerYAnchor.constraint(equalTo: seatIconView.centerYAnchor),

            cardTitleLabel.leadingAnchor.constraint(equalTo: seatIconView.trailingAnchor, constant: 12),
            cardTitleLabel.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 16),
            cardTitleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            
            seatSubtitleLabel.leadingAnchor.constraint(equalTo: cardTitleLabel.leadingAnchor),
            seatSubtitleLabel.topAnchor.constraint(equalTo: cardTitleLabel.bottomAnchor, constant: 2),
            seatSubtitleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            
            formStackView.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 24),
            formStackView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            formStackView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            formStackView.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -24),
            
            nameLabel.topAnchor.constraint(equalTo: nameContainerView.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: nameContainerView.leadingAnchor),
            nameLabel.trailingAnchor.constraint(equalTo: nameContainerView.trailingAnchor),
            
            nameTextField.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            nameTextField.leadingAnchor.constraint(equalTo: nameContainerView.leadingAnchor),
            nameTextField.trailingAnchor.constraint(equalTo: nameContainerView.trailingAnchor),
            nameTextField.bottomAnchor.constraint(equalTo: nameContainerView.bottomAnchor),
            nameTextField.heightAnchor.constraint(equalToConstant: 44),
            
            surnameLabel.topAnchor.constraint(equalTo: surnameContainerView.topAnchor),
            surnameLabel.leadingAnchor.constraint(equalTo: surnameContainerView.leadingAnchor),
            surnameLabel.trailingAnchor.constraint(equalTo: surnameContainerView.trailingAnchor),
            
            surnameTextField.topAnchor.constraint(equalTo: surnameLabel.bottomAnchor, constant: 6),
            surnameTextField.leadingAnchor.constraint(equalTo: surnameContainerView.leadingAnchor),
            surnameTextField.trailingAnchor.constraint(equalTo: surnameContainerView.trailingAnchor),
            surnameTextField.bottomAnchor.constraint(equalTo: surnameContainerView.bottomAnchor),
            surnameTextField.heightAnchor.constraint(equalToConstant: 44),
            
            birthDateLabel.topAnchor.constraint(equalTo: birthDateContainerView.topAnchor),
            birthDateLabel.leadingAnchor.constraint(equalTo: birthDateContainerView.leadingAnchor),
            birthDateLabel.trailingAnchor.constraint(equalTo: birthDateContainerView.trailingAnchor),
            
            birthDateTextField.topAnchor.constraint(equalTo: birthDateLabel.bottomAnchor, constant: 6),
            birthDateTextField.leadingAnchor.constraint(equalTo: birthDateContainerView.leadingAnchor),
            birthDateTextField.trailingAnchor.constraint(equalTo: birthDateContainerView.trailingAnchor),
            birthDateTextField.bottomAnchor.constraint(equalTo: birthDateContainerView.bottomAnchor),
            birthDateTextField.heightAnchor.constraint(equalToConstant: 44),
            
            genderLabel.topAnchor.constraint(equalTo: genderContainerView.topAnchor),
            genderLabel.leadingAnchor.constraint(equalTo: genderContainerView.leadingAnchor),
            genderLabel.trailingAnchor.constraint(equalTo: genderContainerView.trailingAnchor),
            
            genderTextField.topAnchor.constraint(equalTo: genderLabel.bottomAnchor, constant: 6),
            genderTextField.leadingAnchor.constraint(equalTo: genderContainerView.leadingAnchor),
            genderTextField.trailingAnchor.constraint(equalTo: genderContainerView.trailingAnchor),
            genderTextField.bottomAnchor.constraint(equalTo: genderContainerView.bottomAnchor),
            genderTextField.heightAnchor.constraint(equalToConstant: 44),
            
            idNumberLabel.topAnchor.constraint(equalTo: idNumberContainerView.topAnchor),
            idNumberLabel.leadingAnchor.constraint(equalTo: idNumberContainerView.leadingAnchor),
            idNumberLabel.trailingAnchor.constraint(equalTo: idNumberContainerView.trailingAnchor),
            
            idNumberTextField.topAnchor.constraint(equalTo: idNumberLabel.bottomAnchor, constant: 6),
            idNumberTextField.leadingAnchor.constraint(equalTo: idNumberContainerView.leadingAnchor),
            idNumberTextField.trailingAnchor.constraint(equalTo: idNumberContainerView.trailingAnchor),
            idNumberTextField.bottomAnchor.constraint(equalTo: idNumberContainerView.bottomAnchor),
            idNumberTextField.heightAnchor.constraint(equalToConstant: 44),
            
            phoneLabel.topAnchor.constraint(equalTo: phoneContainerView.topAnchor),
            phoneLabel.leadingAnchor.constraint(equalTo: phoneContainerView.leadingAnchor),
            phoneLabel.trailingAnchor.constraint(equalTo: phoneContainerView.trailingAnchor),
            
            phoneTextField.topAnchor.constraint(equalTo: phoneLabel.bottomAnchor, constant: 6),
            phoneTextField.leadingAnchor.constraint(equalTo: phoneContainerView.leadingAnchor),
            phoneTextField.trailingAnchor.constraint(equalTo: phoneContainerView.trailingAnchor),
            phoneTextField.bottomAnchor.constraint(equalTo: phoneContainerView.bottomAnchor),
            phoneTextField.heightAnchor.constraint(equalToConstant: 44),
            
            emailLabel.topAnchor.constraint(equalTo: emailContainerView.topAnchor),
            emailLabel.leadingAnchor.constraint(equalTo: emailContainerView.leadingAnchor),
            emailLabel.trailingAnchor.constraint(equalTo: emailContainerView.trailingAnchor),
            
            emailTextField.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 6),
            emailTextField.leadingAnchor.constraint(equalTo: emailContainerView.leadingAnchor),
            emailTextField.trailingAnchor.constraint(equalTo: emailContainerView.trailingAnchor),
            emailTextField.bottomAnchor.constraint(equalTo: emailContainerView.bottomAnchor),
            emailTextField.heightAnchor.constraint(equalToConstant: 44),
            
        ])
        
    }
    
    func configurePickers() {
        
        birthDateTextField.delegate = self
        genderTextField.delegate = self
        
        genderPicker.delegate = self
        genderPicker.dataSource = self
        
        birthDateTextField.inputView = birthDatePicker
        genderTextField.inputView = genderPicker
        
    }
    
    func addActions() {
        
        birthDatePicker.addTarget(
            self,
            action: #selector(birthDateChanged),
            for: .valueChanged
        )
        
        [
            nameTextField,
            surnameTextField,
            birthDateTextField,
            genderTextField,
            idNumberTextField,
            phoneTextField,
            emailTextField
        ].forEach {
            $0.addTarget(
                self,
                action: #selector(textFieldDidChange),
                for: .editingChanged
            )
        }
        
    }
    
    func createKeyboardToolbar() {

        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let flexibleSpace = UIBarButtonItem(
            barButtonSystemItem: .flexibleSpace,
            target: nil,
            action: nil
        )
        
        let doneButton = UIBarButtonItem(
            barButtonSystemItem: .done,
            target: self,
            action: #selector(dismissPicker)
        )

        toolbar.setItems([flexibleSpace, doneButton], animated: false)
        
        toolbar.isUserInteractionEnabled = true
        
        birthDateTextField.inputAccessoryView = toolbar
        genderTextField.inputAccessoryView = toolbar
        
    }
    
    private func notifyDelegate() {
        let passenger = createPassengerModelIfValid()
        let valid = passenger != nil
        
        delegate?.didUpdatePassengerDetails(
            self,
            passenger: passenger,
            isValid: valid
        )
    }
    
    private func createPassengerModelIfValid() -> PassengerModel? {
        
        guard
            let name = nameTextField.text, !name.isEmpty,
            let surname = surnameTextField.text, !surname.isEmpty,
            let birthDate = birthDateTextField.text, !birthDate.isEmpty,
            let genderText = genderTextField.text, !genderText.isEmpty,
            let idNumber = idNumberTextField.text, !idNumber.isEmpty,
            let phone = phoneTextField.text, !phone.isEmpty,
            let email = emailTextField.text, !email.isEmpty,
            let seat = seatInformation
        else { return nil }
        
        return PassengerModel(
            name: name,
            surname: surname,
            birthDate: birthDatePicker.date,
            idNumber: idNumber,
            gender: GenderType.allCases[genderPicker.selectedRow(inComponent: 0)],
            phoneNumber: phone,
            email: email,
            seatNumber: seat.number
        )
    }
    
    @objc func birthDateChanged() {
        birthDateTextField.text = DateFormatter.shortFormatDate.string(from: birthDatePicker.date)
    }
    
    @objc func dismissPicker() {
        self.endEditing(true)
    }
    
    @objc private func textFieldDidChange() {
        notifyDelegate()
    }
    
}

