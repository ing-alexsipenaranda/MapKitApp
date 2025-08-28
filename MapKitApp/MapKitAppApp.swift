//
//  MapKitAppApp.swift
//  MapKitApp
//
//  Created by william peñaranda on 27/08/25.
//

import SwiftUI

@main
struct MapKitAppApp: App {
    @StateObject var manager = LocationManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(manager)
        }
    }
}
