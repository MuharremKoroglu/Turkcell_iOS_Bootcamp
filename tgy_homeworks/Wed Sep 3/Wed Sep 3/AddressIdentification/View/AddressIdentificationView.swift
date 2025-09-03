//
//  AddressIdentificationView.swift
//  Wed Sep 3
//
//  Created by Muharrem Köroğlu on 4.09.2025.
//

import UIKit
import MapKit

class AddressIdentificationView: UIView {
    
    weak var delegate: AddressIdentificationViewDelegate?
    
    private let mapView: MKMapView = {
        let map = MKMapView()
        map.translatesAutoresizingMaskIntoConstraints = false
        map.isZoomEnabled = true
        map.isScrollEnabled = true
        return map
    }()
    
    private let addressLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.preferredFont(forTextStyle: .body)
        label.textAlignment = .center
        label.textColor = .label
        label.numberOfLines = 0
        label.text = "Address not found."
        return label
    }()
    
    private let openSettingsButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Allow from Settings", for: .normal)
        button.isHidden = true
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        translatesAutoresizingMaskIntoConstraints = false
        
        setUpView()
        setUpConstraints()
        
        openSettingsButton.addTarget(
            self,
            action: #selector(didTapOpenSettingsButton),
            for: .touchUpInside
        )
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension AddressIdentificationView {
    
    func updateAddress(_ address: String) {
        addressLabel.text = address
    }
    
    func updateRegion(_ region: MKCoordinateRegion) {
        mapView.setRegion(region, animated: true)
    }
    
    func showOpenSettingsButton(_ show: Bool) {
        openSettingsButton.isHidden = !show
    }
    
    func addAnnotation(at coordinate: CLLocationCoordinate2D) {
        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        mapView.removeAnnotations(mapView.annotations)
        mapView.addAnnotation(annotation)
    }
}

private extension AddressIdentificationView {
    
    func setUpView() {
        
        addSubViews(
            mapView,
            addressLabel,
            openSettingsButton
        )
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([

            mapView.topAnchor.constraint(equalTo: topAnchor),
            mapView.leadingAnchor.constraint(equalTo: leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: trailingAnchor),
            mapView.bottomAnchor.constraint(equalTo: addressLabel.topAnchor, constant: -10),

            addressLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            addressLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            openSettingsButton.topAnchor.constraint(equalTo: addressLabel.bottomAnchor, constant: 10),
            openSettingsButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            openSettingsButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
        
    }
    
    @objc func didTapOpenSettingsButton() {
        delegate?.didRequestOpenSettings(self)
    }
    
}

