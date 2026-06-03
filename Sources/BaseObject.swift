//
//  BaseObject.swift
//  BaseObject
//
//  Created by Anthony Ezeh on 14/06/2022.
//

import Foundation

let objectChangedEvent = "objectChangedEventEvent"

open class BaseObject<ValueType, DataType>: BaseObjectListener {

    private let queue = DispatchQueue(label: "base-object")

    let uuid = UUID.init().uuidString
    public var key = ""

    public var value: ValueType?
    public var data: DataType?

    public init(_ key: String, value: ValueType?, data: DataType? = nil) {
        super.init()
        
        self.key = key
        self.value = value
        self.data = data

        NotificationCenter.default.addObserver(self,
                                               selector: #selector(eventHandler),
                                               name: NSNotification.Name(rawValue: objectChangedEvent),
                                               object: nil)
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self,
                                                  name: NSNotification.Name(rawValue: objectChangedEvent),
                                                  object: nil)
    }
    
    //MARK: Publics
    public func updateValue(_ newValue: ValueType?) {
        queue.sync {
            value = newValue

            notifyNow()
        }
    }

    func deltaValue(_ field: String, delta: Any) {

    }

    func notifyDelta(_ field: String, delta: Any) {
        queue.sync {
            deltaValue(field, delta: delta)

            notifyListeners(self)

            NotificationCenter.default.post(name: NSNotification.Name(rawValue: objectChangedEvent),
                                            object: BaseObjectDeltaEvent(key, field: field, delta: delta, uuid: uuid),
                                            userInfo: nil)
        }
    }

    public func updateData(_ newData: DataType?) {
        queue.sync {
            data = newData

            notifyNow()
        }
    }

    public func updateValueData(_ newValue: ValueType?, data newData: DataType?) {
        queue.sync {
            value = newValue
            data = newData

            notifyNow()
        }
    }

    public func notify() {
        queue.sync {
            notifyNow()
        }
    }

    public func fire() {
        queue.sync {
            fireNow()
        }
    }

    private func fireNow() {
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: objectChangedEvent),
                                        object: BaseObjectEvent(key, value: value, data: data, uuid: uuid),
                                        userInfo: nil)
    }

    private func notifyNow() {
        notifyListeners(self)
        fireNow()
    }

    //MARK: Events
    @objc func eventHandler(notification: Notification) {
        if (notification.name.rawValue == objectChangedEvent) {
            if let event = notification.object as? BaseObjectEvent {
                if event.key == key, let newValue = event.value as? ValueType {
                    if event.uuid == uuid {
                        // already fired => notifyListeners(self)
                    } else {
                        value = newValue
                        data = event.data as? DataType

                        notifyListeners(self)
                    }
                }
            } else if let event = notification.object as? BaseObjectDeltaEvent {
                if event.key == key {
                    if event.uuid == uuid {
                        // already fired => notifyListeners(self)
                    } else {
                        deltaValue(event.field, delta: event.delta)

                        notifyListeners(self)
                    }
                }
            }
        }
    }
}
