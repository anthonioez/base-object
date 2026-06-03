//
//  BaseObjectListener.swift
//  BaseObject
//
//  Created by Anthony Ezeh on 21/11/2022.
//

import Foundation

open class BaseObjectListener: NSObject {

    private let queue = DispatchQueue(label: "base-object-listener")

    private var listeners = [BaseObjectListenerAction]()

    @discardableResult
    public func addListener(_ action: @escaping () -> (), ui: Bool = false) -> String {
        let listener = BaseObjectListenerAction(callback: action, ui: ui)
        queue.sync {
            listeners.append(listener)
        }
        return listener.uuid
    }

    @discardableResult
    public func addListener(_ action: @escaping (Any?) -> (), ui: Bool = false) -> String {
        let listener = BaseObjectListenerAction(callback: action, ui: ui)
        queue.sync {
            listeners.append(listener)
        }
        return listener.uuid
    }

    public func removeListener(_ uuid: String?) {
        if let uuid = uuid {
            queue.sync {
                listeners.removeAll(where: { listener in
                    return listener.uuid == uuid
                })
            }
        }
    }

    public func removeListeners() {
        queue.sync {
            listeners.removeAll()
        }
    }

    public func notifyListeners(_ value: Any? = nil) {
        let list = Array(listeners)
        list.forEach { listener in
            if listener.ui {
                DispatchQueue.main.async { [weak self] in
                    self?.call(listener, value: value)
                }
            } else {
                queue.async { [weak self] in
                    self?.call(listener, value: value)
                }
            }
        }
    }

    private func call(_ listener: BaseObjectListenerAction, value: Any?) {
        if let methodToCall = listener.action {
            methodToCall()
        } else if let methodToCall = listener.actionWithValue {
            methodToCall(value)
        }
    }

}
