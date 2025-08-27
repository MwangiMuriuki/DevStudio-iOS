//
//  KeychainBootcamp.swift
//  DevStudio
//
//  Created by Ernest Mwangi on 26/08/2025.
//

import SwiftUI
import Security

struct KeychainBootcamp: View {
    @State var email: String = ""
    @State var verifyEmail: String = ""
    @State var password: String = ""
    @State var statusMessage: String = ""
    @State var fetchStatusMessage: String = ""
    @State var showingAlert: Bool = false
    @State var showingFetchAlert: Bool = false

    @FocusState private var isEmailFocused: Bool
    @FocusState private var isFetchEmailFocused: Bool
    @FocusState private var isPasswordFocused: Bool

    var body: some View {
        NavigationStack {
            VStack {
                VStack (alignment: .leading, spacing: 10){

                    Text("Save new Password")
                        .font(.headline)
                        .foregroundColor(.blue)

                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(.separator)
                        .frame(height: 40)
                        .overlay {
                            TextField("Enter Your Email Address", text: $email)
                                .font(.custom("AvenirNext-Medium", size: 15))
                                .keyboardType(.phonePad)
                                .foregroundStyle(.primary)
                                .padding()
                                .focused($isEmailFocused)
                        }

                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(.separator)
                        .frame(height: 40)
                        .overlay {
                            SecureField("Enter Your Password", text: $password)
                                .font(.custom("AvenirNext-Medium", size: 15))
                                .keyboardType(.default)
                                .foregroundStyle(.primary)
                                .padding()
                                .focused($isEmailFocused)
                        }

                    Button(action: {
                        if email.isEmpty {
                            showingAlert.toggle()
                        }
                        else if password.isEmpty{
                            showingAlert.toggle()
                        }
                        else {
                            isEmailFocused = false
                            isPasswordFocused = false

                            do {
                                try savePassword(password: password, email: email)
                            }
                            catch {
                                statusMessage = "There was an error saving your data. Please try again later."
                            }
                        }

                    }, label: {
                        RoundedRectangle(cornerRadius: 25)
                            .foregroundStyle(.red)
                            .frame(width: UIScreen.main.bounds.width - 40, height: 44)
                            .overlay {
                                ZStack {
                                    Text("Save Password")
                                        .font(.custom("AvenirNext-Medium", size: 16))
                                        .foregroundStyle(Color.white)
                                        .frame(width: UIScreen.main.bounds.width - 40, height: 44)
                                }
                            }
                    })
                    .alert(isPresented: $showingAlert) {
                        if email.isEmpty{
                            Alert(title: Text("Error Alert"), message: Text("Please Enter your Email Address"), dismissButton: .default(Text("Got it!")))
                        }
                        else {
                            Alert(title: Text("Error Alert"), message: Text("Please Enter Your Password"), dismissButton: .default(Text("Got it!")))
                        }
                    }

                    Text("\(statusMessage)")
                        .font(.caption)
                        .foregroundColor(.blue)

                    Divider()

                    Text("Fetch Saved Password")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .padding(.top, 10)

                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(.separator)
                        .frame(height: 40)
                        .overlay {
                            TextField("Enter Your Email Address", text: $verifyEmail)
                                .font(.custom("AvenirNext-Medium", size: 15))
                                .keyboardType(.phonePad)
                                .foregroundStyle(.primary)
                                .padding()
                                .focused($isFetchEmailFocused)
                        }

                    Button(action: {
                        if verifyEmail.isEmpty {
                            showingFetchAlert.toggle()
                        }
                        else {
                            isEmailFocused = false
                            isPasswordFocused = false

                            fetchSavedPassword(email: verifyEmail)

                        }

                    }, label: {
                        RoundedRectangle(cornerRadius: 25)
                            .foregroundStyle(.blue)
                            .frame(width: UIScreen.main.bounds.width - 40, height: 44)
                            .overlay {
                                ZStack {
                                    Text("Fetch Password")
                                        .font(.custom("AvenirNext-Medium", size: 16))
                                        .foregroundStyle(Color.white)
                                        .frame(width: UIScreen.main.bounds.width - 40, height: 44)
                                }
                            }
                    })
                    .alert(isPresented: $showingFetchAlert) {
                        Alert(title: Text("Error Alert"), message: Text("Please Enter your Email Address"), dismissButton: .default(Text("Got it!")))
                    }


                    Text("\(fetchStatusMessage)")
                        .font(.caption)
                        .foregroundColor(.blue)

                }

                .padding()

                Spacer(minLength: 0)
            }
            .navigationTitle("Keychain Bootcamp")
            .navigationBarTitleDisplayMode(.inline)
        }

    }


    func savePassword(password: String, email: String) throws{
        // Class, Service, Account, Data
        let data = password.data(using: .utf8) ?? Data()

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: "keychain-bootcamp",
            kSecAttrAccount as String: email,
            kSecValueData as String: data
        ]

        SecItemDelete(query as CFDictionary) //Delete any existing query
        let status = SecItemAdd(query as CFDictionary, nil)

        guard status == errSecSuccess else {
            throw KeychainError.genericError(status)
        }

        print("Saved password to keychain!")
        statusMessage = "Saved password to keychain!"

    }

    func fetchSavedPassword(email: String) {
        // Class, Service, Account, Return-Data, MatchLimit
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: "keychain-bootcamp",
            kSecAttrAccount as String: email,
            kSecReturnData as String: kCFBooleanTrue as Any,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess else {
            fetchStatusMessage = "No password found for \(email)"
            return
        }

        guard let data = result as? Data else { return }

        var stringData = String(data: data, encoding: .utf8)

        print("Fetched Data: \(stringData)")

        fetchStatusMessage = "Password Found Successfully! Proceed..."

    }
}

#Preview {
    KeychainBootcamp()
}

enum KeychainError: Error {
    case itemNotFound
    case genericError(OSStatus)
}
