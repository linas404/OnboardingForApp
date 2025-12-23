//
//  ContentView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI

struct ContentView: View {
  @State private var isPresented = true
  
  var body: some View {
    Text("Hello, world!")
      .fullScreenCover(isPresented: $isPresented) {
        OnboardingCinematicView(isPresented: $isPresented)
      }
  }
}

#Preview {
  ContentView()
}
