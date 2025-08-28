//
//  MapViewComponents.swift
//  MapKitApp
//
//  Created by william peñaranda on 27/08/25.
//

import SwiftUI
import MapKit


extension MapView{
    var topTrailingOverlayview: some View{
        VStack(spacing:-5){
            IconView(systenName: "map.fill")
                .onTapGesture {
                    self.ViewModel.mapStyle =  ViewModel.mapStyle.toogle()
                }
            if ViewModel.isLoading{
                ProgressView()
                    .font(.title3)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 44, height: 46)
                            .foregroundColor(.init(.systemBackground))
                    )
                    .padding()
            } else{
                IconView(systenName: "location.fill")
                    .onTapGesture {
                        withAnimation{
                            ViewModel.cameraPosition = .region(ViewModel.region)
                        }
                    }
            }
        }
    }
    
}
extension MapView{
    var bottomTrailingOverlayView: some View{
        HStack(spacing:-10){
            IconView(systenName: "sun.min.fill",
                     imageColor: .yellow)
            .offset(x:-10)
            Text("27°")
                .foregroundColor(.init(.gray))
                .font(.title3)
                .offset(x:-13)
        }.background(
                RoundedRectangle(cornerRadius: 10)
                .frame(width: 62, height: 46)
                .foregroundColor(.init(.systemBackground))
        ).offset(y:-100)
        }
    
}

extension MapView{
    var bottomLeadingOverlayView: some View{
        IconView(systenName: "binoculars.fill")
            .frame(width: 62,height: 46)
            .offset(y:-100)
            .onTapGesture {
                Task{
                    guard let coordinate = ViewModel.viewingRegion?.center else{
                        showErrorAlert = true
                        return
                    }
                    await ViewModel.fetchLookAroundPreview(coordinate: coordinate)
                    ViewModel.isLoading = false
                        
                    
                    
                }
            }
    }
}

extension MapView{
    var lookAroundPreviewView: some View{
        VStack{
            LookAroundPreview(scene: $ViewModel.lookAroundScene)
                .frame(height: lookAroundViewIsExpanded ? UIScreen.main.bounds.height - 32: 300)
                .animation(.easeInOut, value: ViewModel.lookAroundScene)
                .overlay(alignment: .topTrailing, content: {
                    
                    VStack{
                        IconView(systenName: "xmark.circle.fill")
                            .frame(width: 62, height: 46)
                            .onTapGesture {
                                Task{
                                    ViewModel.lookAroundScene = nil
                                    lookAroundViewIsExpanded = false
                                }
                            }
                        IconView(systenName: lookAroundViewIsExpanded ? "arrow.dow,.right.and.arrow.up.left" : "arrow.up.backward.and.arrow.down.forward")
                            .frame(width: 62,height: 46)
                            .onTapGesture {
                                Task{
                                    lookAroundViewIsExpanded.toggle()
                                }
                            }
                    }.padding(.vertical)
                }).padding(.horizontal, 4)
                Spacer()
        }
    }
}
