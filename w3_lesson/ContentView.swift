//
//  ContentView.swift
//  w3_lesson
//
//  Created by natalee chen on 19/09/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color("background_color")
                .ignoresSafeArea()
            
            
            ScrollView {
                VStack {
                    Image(.myPhoto)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .padding(.bottom, 30)
                        .padding(.top, 35)
                    
                    HStack {
                        Text("Natalee Chen")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("|")
                        Text("Sophomore @ NTU")
                            .foregroundColor(.secondary)
                    }
                    
                    Text("Gallery")
                        .font(.title)
                        .fontWeight(.semibold)
                        .kerning(1.2)
                        .padding(.top, 25)
                    
                    GalleryView(height: 250, background: .galleryBackground)
                    
                    AboutView()
                    
                    HStack(spacing: 8) {
                        Image(systemName: "envelope")
                        //Markdown
                        Text("[b13106012@g.ntu.edu.tw](https://mail.google.com/mail/?view=cm&fs=1&to=b13106012@g.ntu.edu.tw)")
                            .tint(.gray)
                    }
                    .font(.subheadline)
                    .foregroundStyle(.gray)
                    .padding(.top, 160)
                }
                .padding(.horizontal)
            }
        }
    }
}

private struct GalleryView: View {
    let height: CGFloat
    let background: Color
    
    // project URLs
    private let githubProfileURL = URL(string: "https://github.com/nat051218")!
    private let hatchURL = URL(string: "https://github.com/nat051218/hatch")!
    private let meowyURL = URL(string: "https://github.com/nat051218/meowy")!
    private let braidlyURL = URL(string: "https://github.com/nat051218/calendar")!
    private let meallionURL = URL(string: "https://github.com/nat051218/Meallion")!
                                  
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                
                // Hatch!
                VStack(alignment: .leading, spacing: 8) {
                    Link(destination: hatchURL) {
                        Image(.projectHatch)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height: 110)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .accessibilityLabel("Open Hatch! on GitHub")
                    
                    Text("Hatch!")
                        .font(.headline)
                    Text("HTML website")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(
                        """
                        Bridging designers
                        & creators
                        """
                    )
                    .font(.footnote)
                }
                .frame(width: 160, alignment: .leading)
                
                // Meowy
                VStack(alignment: .leading, spacing: 8) {
                    Link(destination: meowyURL) {
                        Image(.projectMeowy)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height: 110)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .accessibilityLabel("Open Meowy on GitHub")
                    
                    Text("Meowy")
                        .font(.headline)
                    Text("macOS App")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(
                        """
                        Tamagotchi app
                        to keep you motivated!
                        """
                    )
                    .font(.footnote)
                }
                .frame(width: 160, alignment: .leading)
                
                // Braidly
                VStack(alignment: .leading, spacing: 8) {
                    Link(destination: braidlyURL) {
                        Image(.projectBraidly)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height: 110)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .accessibilityLabel("Open Braidly on GitHub")
                    
                    Text("Braidly")
                        .font(.headline)
                    Text("C# console app")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(
                        """
                        Boost your career, 
                        book a coffee chat!
                        """
                    )
                    .font(.footnote)
                }
                .frame(width: 160, alignment: .leading)
                
                // Meallion
                VStack(alignment: .leading, spacing: 8) {
                    Link(destination: meallionURL) {
                        Image(.projectMeallion)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 110, height: 110)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .accessibilityLabel("Open Meallion on GitHub")
                    
                    Text("Meallion")
                        .font(.headline)
                    Text("iOS App")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(
                        """
                        Solution for 
                        "What to eat today?" 
                        """
                    )
                    .font(.footnote)
                }
                .frame(width: 160, alignment: .leading)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 20)
        }
        .frame(height: height)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(background)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }
}

private struct AboutView: View {
    private let outerRadius: CGFloat = 25
    private let gap: CGFloat = 16
    private let colors: [Color] = [.upperLeft, .upperRight, .bottomLeft, .bottomRight]
    
    var body : some View {
        Text("About")
            .font(.title)
            .fontWeight(.semibold)
            .kerning(1.2)
            .padding(.top, 25)
        
        HStack(spacing: gap) {
            VStack(spacing: gap) {
                // Top-left piece
                UnevenRoundedRectangle(topLeadingRadius: outerRadius)
                    .fill(colors[0].opacity(0.9))
                    .frame(maxWidth: .infinity)
                    .aspectRatio(1, contentMode: .fit)
                    .shadow(color: colors[0].opacity(0.2), radius: 6, x: 0, y: 3)
                    .overlay(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Languages")
                                .font(.system(size: 22, weight: .semibold))
                                .italic()
                                .foregroundStyle(.upperLeftText)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .multilineTextAlignment(.center)
                            
                            Group {
                                Label("Mandarin", systemImage: "text.bubble")
                                Label("English", systemImage: "text.bubble")
                                Label("Japanese", systemImage: "text.bubble")
                                Label("Thai", systemImage: "text.bubble")
                            }
                            .font(.callout)
                            .foregroundStyle(.upperLeftText.opacity(0.9))
                        }
                        .padding(12)
                    }
                
                // Bottom-left piece
                UnevenRoundedRectangle(bottomLeadingRadius: outerRadius)
                    .fill(colors[2].opacity(0.9))
                    .frame(maxWidth: .infinity)
                    .aspectRatio(1, contentMode: .fit)
                    .shadow(color: colors[2].opacity(0.2), radius: 6, x: 0, y: 3)
                    .overlay(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Strengths")
                                .font(.system(size: 22, weight: .semibold))
                                .italic()
                                .foregroundStyle(.bottomLeftText)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .multilineTextAlignment(.center)
                            
                            Group {
                                Label("Adaptability", systemImage: "lightbulb")
                                Label("Initiative", systemImage: "lightbulb")
                                Label("Detail-Oriented", systemImage: "lightbulb")
                                Label("Creativity", systemImage: "lightbulb")
                            }
                            .font(.callout)
                            .foregroundStyle(.upperLeftText.opacity(0.9))
                        }
                        .padding(12)
                    }
            }
            
            VStack(spacing: gap) {
                // Top-right piece
                UnevenRoundedRectangle(topTrailingRadius: outerRadius)
                    .fill(colors[1].opacity(0.9))
                    .frame(maxWidth: .infinity)
                    .aspectRatio(1, contentMode: .fit)
                    .shadow(color: colors[1].opacity(0.2), radius: 6, x: 0, y: 3)
                    .overlay(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Skills")
                                .font(.system(size: 22, weight: .semibold))
                                .italic()
                                .foregroundStyle(.upperRightText)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .multilineTextAlignment(.center)
                            
                            Group {
                                Label("Swift / SwiftUI", systemImage: "wrench.and.screwdriver")
                                Label("HTML / CSS", systemImage: "wrench.and.screwdriver")
                                Label("C#", systemImage: "wrench.and.screwdriver")
                                Label("Illustration", systemImage: "wrench.and.screwdriver")
                            }
                            .font(.callout)
                            .foregroundStyle(.upperLeftText.opacity(0.9))
                        }
                        .padding(12)
                    }
                
                // Bottom-right piece
                UnevenRoundedRectangle(bottomTrailingRadius: outerRadius)
                    .fill(colors[3].opacity(0.9))
                    .frame(maxWidth: .infinity)
                    .aspectRatio(1, contentMode: .fit)
                    .shadow(color: colors[3].opacity(0.2), radius: 6, x: 0, y: 3)
                    .overlay(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Experiences")
                                .font(.system(size: 22, weight: .semibold))
                                .italic()
                                .foregroundStyle(.bottomRightText)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .multilineTextAlignment(.center)
                            
                            Group {
                                Label("Projects", systemImage: "map")
                                Label("Volunteering", systemImage: "map")
                                Label("Initiatives", systemImage: "map")
                                Label("Awards", systemImage: "map")
                            }
                            .font(.callout)
                            .foregroundStyle(.upperLeftText.opacity(0.9))
                        }
                        .padding(12)
                    }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 12)
    
    }
}

#Preview {
    ContentView()
}
