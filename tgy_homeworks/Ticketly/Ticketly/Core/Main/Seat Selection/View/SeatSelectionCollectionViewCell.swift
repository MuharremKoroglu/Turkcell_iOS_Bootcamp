//
//  SeatSelectionCollectionViewCell.swift
//  Ticketly
//
//  Created by Muharrem Köroğlu on 14.09.2025.
//

import UIKit

class SeatSelectionCollectionViewCell: UICollectionViewCell {
    
    static let identifier = "SeatSelectionCollectionViewCell"
    
    private let seatNumberLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14, weight: .bold)
        label.textAlignment = .center
        label.textColor = .darkGray
        return label
    }()
    
    override var isSelected: Bool {
        didSet {
            if seat?.isTaken == false && seat?.isHall == false {
                updateAppearance()
            }
        }
    }
    
    private var seat: SeatModel?
    
    override init(frame: CGRect) {
        super.init(frame: frame)

        setUpCell()
        setUpConstraints()

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension SeatSelectionCollectionViewCell {
    
    func configure(with seat: SeatModel) {
        self.seat = seat
        
        guard !seat.isHall else {
            isHidden = true
            return
        }
        
        isHidden = false
        seatNumberLabel.text = "\(seat.number)"
        isUserInteractionEnabled = !seat.isTaken
        updateAppearance()
    }
    
    func setEnabled(_ enabled: Bool) {
        guard !isSelected, seat?.isTaken == false else { return }
        alpha = enabled ? 1.0 : 0.5
        isUserInteractionEnabled = enabled
    }
    
}

private extension SeatSelectionCollectionViewCell {
    
    func setUpCell() {
        
        contentView.layer.cornerRadius = 8
        contentView.layer.borderWidth = 1.5
        contentView.clipsToBounds = true
        
        contentView.addSubview(seatNumberLabel)
        
    }
    
    func setUpConstraints() {
        
        NSLayoutConstraint.activate([
            
            seatNumberLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            seatNumberLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
            
        ])
        
    }
    
    func updateAppearance() {
        
        guard let seat = self.seat else { return }

        if seat.isTaken {
            
            switch seat.gender {
            case .male:
                contentView.backgroundColor = .systemBlue.withAlphaComponent(0.8)
                contentView.layer.borderColor = UIColor.systemBlue.cgColor
            case .female:
                contentView.backgroundColor = .systemPink.withAlphaComponent(0.8)
                contentView.layer.borderColor = UIColor.systemPink.cgColor
            case .unknown:
                contentView.backgroundColor = .systemGray5
                contentView.layer.borderColor = UIColor.systemGray3.cgColor
            }
            
            seatNumberLabel.textColor = .white
            
        } else {
            
            contentView.backgroundColor = isSelected ? .customOrange : .white
            contentView.layer.borderColor = UIColor.customOrange.cgColor
            seatNumberLabel.textColor = isSelected ? .white : .accent
            
        }
    }
    
}


