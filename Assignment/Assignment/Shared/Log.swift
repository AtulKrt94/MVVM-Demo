//
//  Log.swift
//  Assignment
//
//  Created by Atul Kumar  on 05/02/26.
//
import Foundation
import os

enum Log {
    private static let api = Logger(subsystem: Bundle.main.bundleIdentifier ?? "App", category: "API")
    private static let ui = Logger(subsystem: Bundle.main.bundleIdentifier ?? "App", category: "UI")

    static func api(_ message: String, level: OSLogType = .info) {
        #if DEBUG
        api.log(level: level, "\(message, privacy: .public)")
        #endif
    }

    static func ui(_ message: String, level: OSLogType = .info) {
        #if DEBUG
        ui.log(level: level, "\(message, privacy: .public)")
        #endif
    }
    
    static func error(_ message: String) {
        api.error("\(message, privacy: .public)")
    }
}
