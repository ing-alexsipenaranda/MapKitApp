//
//  MapViewModel.swift
//  MapKitApp
//
//  Created by william peñaranda on 27/08/25.
//

import Foundation
import Observation
import MapKit
import SwiftUI

enum MyMapStyle: Int {
    case standard = 0
    case imagery
    case hybryd
    
    func toMapStyle() -> MapStyle{
        switch self {
        case .standard: return .standard
        case .imagery: return .imagery
        case .hybryd: return .hybrid
        }
    }
    func toogle()-> MyMapStyle{
        switch self {
        case .standard: return .imagery
        case .imagery: return .hybryd
        case .hybryd: return .standard
        }
    }
}
@Observable class MapViewModel{
    var cameraPosition: MapCameraPosition
    var location: CLLocation?
    var region: MKCoordinateRegion
    var mapSelection: MKMapItem?
    
    var mapStyle: MyMapStyle = .standard
    
    var isLoading : Bool = false
    
    var viewingRegion: MKCoordinateRegion?
    
    var routeDisplaying : Bool = false
    var lookAroundScene: MKLookAroundScene?
    
    
    init( location: CLLocation?,
          region: MKCoordinateRegion) {
        self.cameraPosition = .region(region)
        self.location = location
        self.region = region
    }
}

extension MapViewModel{
    func fetchLookAroundPreview(coordinate: CLLocationCoordinate2D) async{
        isLoading = true
        lookAroundScene = nil
        let request = MKLookAroundSceneRequest(coordinate: coordinate)
        lookAroundScene = try? await request.scene
    }
}
