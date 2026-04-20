//
//  DoneTestApp.swift
//  DoneTest
//
//  Created by Ishan Malviya on 20/04/26.
//

import SwiftUI

@main
struct DoneTestApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                HomeView()
            }
            .navigationViewStyle(.stack)
        }
    }
}
