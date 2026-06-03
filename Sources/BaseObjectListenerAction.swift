//
//  BaseObjectListenerAction.swift
//  BaseObject
//
//  Created by Anthony Ezeh on 21/11/2022.
//

import Foundation

public class BaseObjectListenerAction {

    let uuid = UUID.init().uuidString
    let action:(() -> ())?
    let actionWithValue:((Any?) -> ())?
    let ui: Bool

    public init(callback: @escaping (() -> ()), ui: Bool = false) {
        self.ui = ui
        self.action = callback
        self.actionWithValue = nil
    }

    public init(callback: @escaping ((Any?) -> ()), ui: Bool = false) {
        self.ui = ui
        self.action = nil
        self.actionWithValue = callback
    }

}
