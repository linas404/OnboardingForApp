//
//  OnboardingProgressView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI

struct OnboardingProgressView: View {
  @Binding var step: Int
  
  var body: some View {
    HStack {
      ZStack {
        Circle().foregroundColor(step >= 0 ? Color.blue : Color.white.opacity(0.3))
        Image(systemName: "text.document")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(maxWidth: 20, maxHeight: 20, alignment: .center)
          .clipped()
      }
      .foregroundColor(.white)
      .scaleEffect(step >= 0 ? 1.2 : 0.8)
      .frame(width: 30, height: 30)
      
      Spacer()
        .background {
          Rectangle()
            .frame(width: .infinity, height: 2)
            .foregroundColor(step > 0 ? Color.blue : Color.white.opacity(0.1))
            .padding(.horizontal)
        }
      
      ZStack {
        Circle().foregroundColor(step >= 1 ? Color.blue : Color.white.opacity(0.3))
        Image(systemName: step >= 1 ? "document.viewfinder" : "document.viewfinder.fill")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(maxWidth: 20, maxHeight: 20, alignment: .center)
          .clipped()
          .opacity(step >= 1 ? 1.0 : 0.5)
      }
      .foregroundColor(.white)
      .scaleEffect(step >= 1 ? 1.2 : 0.8)
      .frame(width: 30, height: 30)
      
      Spacer()
        .background {
          Rectangle()
            .frame(width: .infinity, height: 2)
            .foregroundColor(step > 1 ? Color.blue : Color.white.opacity(0.1))
            .padding(.horizontal)
        }
      
      ZStack {
        Circle().foregroundColor(step >= 2 ? Color.blue : Color.white.opacity(0.3))
        Image(systemName: step >= 2 ? "translate" : "translate")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .frame(maxWidth: 20, maxHeight: 20, alignment: .center)
          .clipped()
          .opacity(step >= 2 ? 1.0 : 0.5)
      }
      .foregroundColor(.white)
      .scaleEffect(step >= 2 ? 1.2 : 0.8)
      .frame(width: 30, height: 30)
      
    }
    .padding(.vertical)
    .padding(.horizontal, 50)
  }
}

#Preview {
  OnboardingProgressView(step: .constant(1))
}
