//
//  BaseObjectDeltaEvent.swift
//  BaseObject
//
//  Created by Anthony Ezeh on 21/11/2022.
//

import Foundation

class BaseObjectDeltaEvent {

    let uuid: String
    let key: String
    let field: String
    let delta: Any

    init(_ key: String, field: String, delta: Any, uuid: String?) {
        self.uuid = uuid ?? ""
        self.key = key
        self.field = field
        self.delta = delta
    }

}
