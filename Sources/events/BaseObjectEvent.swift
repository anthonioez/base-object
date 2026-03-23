//
//  BaseObjectEvent.swift
//  BaseObject
//
//  Created by Anthony Ezeh on 21/11/2022.
//

import Foundation

class BaseObjectEvent {

    let uuid: String
    let key: String
    let value: Any?
    let data: Any?

    init(_ key: String, value: Any?, data: Any?, uuid: String?) {
        self.uuid = uuid ?? ""
        self.key = key
        self.value = value
        self.data = data
    }

}
