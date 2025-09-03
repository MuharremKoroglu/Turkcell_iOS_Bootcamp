//
//  ViewController.swift
//  Wed Sep 3
//
//  Created by Muharrem Köroğlu on 3.09.2025.
//

import UIKit
import MapKit
import CoreLocation

class AddressIdentificationViewController: UIViewController {
    
    private let locationManager = CLLocationManager()
    private let geocoder = CLGeocoder()
    
    private let addressIdentificationView = AddressIdentificationView(
        frame: .zero
    )
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
                
        setUpViews()
        setUpConstraints()
        
        addressIdentificationView.delegate = self
        configureLocationManager()
    }
}

extension AddressIdentificationViewController: AddressIdentificationViewDelegate {
    
    func didRequestOpenSettings(_ addressIdentificationView: AddressIdentificationView) {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }
}

extension AddressIdentificationViewController: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        checkLocationAuthorization()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        
        let region = MKCoordinateRegion(
            center: location.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.001, longitudeDelta: 0.001)
        )
        
        addressIdentificationView.updateRegion(region)
        addressIdentificationView.addAnnotation(at: location.coordinate)
        reverseGeocode(location: location)
    }
}

private extension AddressIdentificationViewController {
    
    func setUpViews() {
        view.addSubview(addressIdentificationView)
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            addressIdentificationView.topAnchor.constraint(equalTo: view.topAnchor),
            addressIdentificationView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            addressIdentificationView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            addressIdentificationView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        ])
        
    }
    
    func configureLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        
        checkLocationAuthorization()
    }
    
    func checkLocationAuthorization() {
        switch locationManager.authorizationStatus {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            locationManager.startUpdatingLocation()
            addressIdentificationView.showOpenSettingsButton(false)
        case .restricted, .denied:
            addressIdentificationView.showOpenSettingsButton(true)
            addressIdentificationView.updateAddress("Location permission not granted.")
        default:
            break
        }
    }
    
    func reverseGeocode(location: CLLocation) {
        geocoder.reverseGeocodeLocation(location) { [weak self] placemarks, _ in
            guard let self = self, let placemark = placemarks?.first else { return }
            
            let address = [
                placemark.thoroughfare,
                placemark.subThoroughfare,
                placemark.locality,
                placemark.administrativeArea,
                placemark.country
            ]
                .compactMap { $0 }
                .joined(separator: " ")
            
            self.addressIdentificationView.updateAddress(address)
        }
    }
}

