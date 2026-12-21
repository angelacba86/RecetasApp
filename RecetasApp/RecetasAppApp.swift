//
//  RecetasAppApp.swift
//  RecetasApp
//
//  Created by Miguel Ramirez on 20/12/26.
//

import SwiftUI
import FirebaseCore

@main
struct RecetasAppApp: App {
    init() {

        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
