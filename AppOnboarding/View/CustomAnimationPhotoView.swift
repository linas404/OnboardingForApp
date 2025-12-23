//
//  CustomAnimationPhotoView.swift
//  AppOnboarding
//
//  Created by Linas on 21/12/2025.
//

import SwiftUI

struct CustomAnimationPhotoView: View {
  
  @State private var handOpacity: CGFloat = 0
  @State private var flashOpacity: CGFloat = 0
  @State private var identifiedOpacity: CGFloat = 0
  @State private var allOpacity: CGFloat = 0
  
  var body: some View {
    ZStack {
      Image("onboarding-doc-wireframe")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .clipped()
        .padding()
        .opacity(handOpacity == 0 ? 1 : 0.4 )
        .scaleEffect(handOpacity == 0 ? 1.0 : 1.1)
        .blur(radius: handOpacity == 0 ? 0 : 4)
      
      ZStack {
        if identifiedOpacity == 0 {
          Image("onboarding-hand-animation-1")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .clipped()
            .padding()
          
          Image("onboarding-hand-animation-2")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .clipped()
            .padding()
            .opacity(identifiedOpacity == 0 ? flashOpacity : 0)
        }
        Image("onboarding-hand-animation-3")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .clipped()
          .padding()
          .opacity(identifiedOpacity)
      }
      .scaleEffect(handOpacity == 0 ? 1.5 : 1.0)
      .opacity(handOpacity)
    }
    .opacity(allOpacity)
    .onAppear {
      handOpacity = 1
      flashOpacity = 1
      identifiedOpacity = 0
      allOpacity = 0.001
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        doAnimation()
      }
    }
  }
  
  func doAnimation() {
    handOpacity = 0
    flashOpacity = 0
    identifiedOpacity = 0
    allOpacity = 0
    
    withAnimation(.easeInOut(duration: 0.4)) {
      allOpacity = 1
    }
    
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
      
      //hand moves in
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        withAnimation(.easeInOut(duration: 1.7)) {
          handOpacity = 1
        }
        //phone animation chain, starting with flash going off
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5 ) {
          withAnimation(.easeInOut(duration: 0.2)) {
            flashOpacity = 1
          }
          //fish identification animation:
          DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation(.easeInOut(duration: 0.2)) {
              identifiedOpacity = 1
            }
            //fade to black
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.3) {
              withAnimation(.easeInOut(duration: 0.4)) {
                allOpacity = 0
              }
              DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                doAnimation()
              }
            }
          }
        }
      }
    }
  }
}

#Preview {
  CustomAnimationPhotoView()
    .preferredColorScheme(.dark)
}
