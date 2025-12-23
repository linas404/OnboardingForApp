//
//  OnboardingHeaderView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI

struct OnboardingHeaderView: View {
  var body: some View {
    VStack {
      Image("hero-header")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .clipped()
      
      Spacer()
      
      Image("hero-footer")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .clipped()
        .opacity(0.5)
    }
    .ignoresSafeArea()
  }
}

#Preview {
  OnboardingHeaderView()
}
