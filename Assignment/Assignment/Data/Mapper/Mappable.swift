//
//  Mappable.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//

import Foundation

protocol Mappable {
    associatedtype DomainModel
    func toDomain() -> DomainModel
}
