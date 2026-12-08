//
//  AppBackgroundView.swift
//  #5-linguistics
//
//  Created by 115-1student20 on 2026/12/1.
//

import SwiftUI

struct AppBackgroundView: View {
    var body: some View {
        GeometryReader { geo in
            Image("AppBg") 
                .resizable()
                .scaledToFill()
                .frame(width: geo.size.width, height: geo.size.height)
                .clipped()
                .opacity(0.65)
        }
        .ignoresSafeArea()
    }
}
