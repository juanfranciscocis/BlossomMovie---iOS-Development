//
//  ContentView.swift
//  BlossomMovie
//
//  Created by Juan Cisneros on 12/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab(Constants.homeString,systemImage: Constants.homeIconString){
                HomeView()
            }
            Tab(Constants.upcomingString,systemImage: Constants.upcomingIconString){
                Text(Constants.upcomingString)
            }
            Tab(Constants.searchString,systemImage: Constants.searchIconString){
                Text(Constants.searchString)
            }
            Tab(Constants.downloadString,systemImage: Constants.downloadIconString){
                Text(Constants.downloadString)
            }
        }
        
        .onAppear{
            if let config = APIConfig.shared {
                print("TMDB Base URL: \(config.tmdbBaseURL)")
                print("TMDB API Key: \(config.tmbdAPIKey)")
            }
        }
    }
}

#Preview {
    ContentView()
}
