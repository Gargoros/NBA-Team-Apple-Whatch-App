//
//  Measurement+Extensions.swift
//  NBATeam Watch App
//
//  Created by Mikhail Zhachko on 10/12/2026.
//

import Foundation

import Foundation

extension Measurement where UnitType : UnitLength {
    var displayHeight: String? {
        guard let measurement = self as? Measurement<UnitLength> else {
            return nil
        }
        let meters = measurement.converted(to: .meters).value
        return LengthFormatters.imperialLengthFormatter.string(fromMeters: meters)
    }
}
