import SwiftUI

struct LoginView: View {
    @EnvironmentObject var session: SessionStore
    @State private var user = ""
    @State private var pass = ""
    @State private var showError = false

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            VStack(spacing: 8) {
                Image(systemName: "square.stack.3d.up.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.accentColor)
                Text("SuperApp")
                    .font(.largeTitle).bold()
                Text("Ingresa para continuar")
                    .font(.subheadline).foregroundColor(.secondary)
            }

            VStack(spacing: 14) {
                TextField("Usuario", text: $user)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                SecureField("Contraseña", text: $pass)
                    .textFieldStyle(.roundedBorder)

                if showError {
                    Text("Usuario o contraseña incorrectos")
                        .font(.caption)
                        .foregroundColor(.red)
                }
            }
            .padding(.horizontal, 32)

            Button {
                if !session.login(user: user, pass: pass) {
                    showError = true
                }
            } label: {
                Text("Entrar")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 32)
            .disabled(user.isEmpty || pass.isEmpty)

            VStack(spacing: 4) {
                Text("Usuarios de prueba:")
                    .font(.caption).foregroundColor(.secondary)
                Text("admin / 1234  •  angel / angel123  •  alumno / tecmilenio")
                    .font(.caption2).foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 32)

            Spacer()
        }
        .onChange(of: user) { _ in showError = false }
        .onChange(of: pass) { _ in showError = false }
    }
}
