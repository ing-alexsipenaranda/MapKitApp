//
//  MapView.swift
//  MapKitApp
//
//  Created by william peñaranda on 27/08/25.
//

import SwiftUI
import Observation
import MapKit

struct MapView: View {
    @Bindable var ViewModel: MapViewModel
    @State var showErrorAlert = false
    @State var lookAroundViewIsExpanded: Bool = false
    init(ViewModel: MapViewModel) {
        self.ViewModel = ViewModel
    }
    
    var body: some View {
        ZStack{
            mapView
            if ViewModel.lookAroundScene != nil{
                lookAroundPreviewView
            }
        }.alert(isPresented: $showErrorAlert){
            Alert(title: Text("Mensaje Importante"),
                    message: Text("Error inesperado"),
                  dismissButton: .default(Text("Entendido"))
            )
        }
    }
    
    var mapView: some View{
        Map(position:$ViewModel.cameraPosition,
            selection: $ViewModel.mapSelection){
            UserAnnotation()
            
            if ViewModel.lookAroundScene != nil{
                if let coordinate = ViewModel.viewingRegion?.center{
                    Annotation("Library",
                               coordinate: coordinate){
                        AnimatedMarker(systemName: "binoculars.fill",
                                       imageColor: .green,
                                       backgroundColor: .clear)
                    }.annotationTitles(.hidden)
                }
            }
            
        }.mapStyle(ViewModel.mapStyle.toMapStyle())
            .onMapCameraChange { ctx in
                ViewModel.viewingRegion = ctx.region
            }
            .overlay(alignment: .topTrailing){
                topTrailingOverlayview
            }
            .overlay(alignment: .bottomTrailing){
                bottomTrailingOverlayView
            }
            .overlay(alignment: .bottomLeading){
             
                if(!ViewModel.routeDisplaying){
                    bottomLeadingOverlayView
                }
            }
        
        
        
    }
}

