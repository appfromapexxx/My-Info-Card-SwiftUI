//
//  ContentView.swift
//  AppfromapeCard
//
//  Created by 程式猿 on 2021/3/15.
//

import SwiftUI

private struct Profile {
    let name: String
    let title: String
    let bio: String
    let avatarName: String
}

private struct Contact: Identifiable {
    let id: String
    let icon: String
    let title: String
    let value: String
    let color: Color
    let url: URL?
}

struct ContentView: View {
    private let profile = Profile(
        name: "Appfromape",
        title: "Python Developer",
        bio: "Building automation and backend services with a focus on clean APIs.",
        avatarName: "appfromape"
    )

    private let contacts: [Contact] = [
        Contact(
            id: "phone",
            icon: "phone.fill",
            title: "Phone",
            value: "+886 912 345 678",
            color: .green,
            url: URL(string: "tel:+886912345678")
        ),
        Contact(
            id: "mail",
            icon: "envelope.open.fill",
            title: "Email",
            value: "me@appfromape.com",
            color: .red,
            url: URL(string: "mailto:me@appfromape.com")
        )
    ]

    var body: some View {
        ZStack {
            background
            ScrollView {
                VStack(spacing: 24) {
                    ProfileHeader(profile: profile)
                    ContactList(contacts: contacts)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 40)
            }
        }
    }

    private var background: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.07, green: 0.49, blue: 0.43),
                    Color(red: 0.09, green: 0.63, blue: 0.52)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 240, height: 240)
                .blur(radius: 30)
                .offset(x: 100, y: -120)

            Circle()
                .fill(Color.black.opacity(0.08))
                .frame(width: 220, height: 220)
                .blur(radius: 24)
                .offset(x: -120, y: 140)
        }
    }
}

private struct ProfileHeader: View {
    let profile: Profile

    var body: some View {
        VStack(spacing: 16) {
            Image(profile.avatarName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 160, height: 160)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 6))
                .shadow(color: Color.black.opacity(0.2), radius: 16, x: 0, y: 10)

            Text(profile.name)
                .font(Font.custom("Ranchers-Regular", size: 40))
                .foregroundColor(.white)

            Text(profile.title.uppercased())
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundColor(Color.white.opacity(0.9))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Capsule().fill(Color.white.opacity(0.15)))

            Text(profile.bio)
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(Color.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 12)
        }
    }
}

private struct ContactList: View {
    let contacts: [Contact]

    var body: some View {
        VStack(spacing: 12) {
            ForEach(contacts) { contact in
                ContactRow(contact: contact)
            }
        }
    }
}

private struct ContactRow: View {
    let contact: Contact

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(contact.color.opacity(0.16))
                    .frame(width: 44, height: 44)
                Image(systemName: contact.icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(contact.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(contact.title)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundColor(Color.primary.opacity(0.7))
                Text(contact.value)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.primary)
            }

            Spacer()

            if let url = contact.url {
                Link(destination: url) {
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(contact.color)
                        .frame(width: 32, height: 32)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(contact.color.opacity(0.12))
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1), radius: 12, x: 0, y: 6)
        )
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
