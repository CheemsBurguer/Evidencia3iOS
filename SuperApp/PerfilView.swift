import SwiftUI

struct PerfilView: View {
    @EnvironmentObject var session: SessionStore

    let name = "Pou"
    let age = "20"
    let favoriteColor = "Black"

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "person.crop.circle.fill")
                .imageScale(.large)
                .foregroundColor(.accentColor)
                .font(.system(size: 60))

            Text("Hola, \(session.currentUser)!")
                .font(.title)

            VStack(spacing: 8) {
                Text(name).font(.headline)
                Text("Edad: \(age)")
                Text("Color favorito: \(favoriteColor)")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.systemGray6))
            .cornerRadius(15)
            .padding(.horizontal)

            Spacer()

            Button {
                session.logout()
            } label: {
                Label("Cerrar Sesión", systemImage: "rectangle.portrait.and.arrow.right")
                    .foregroundColor(.red)
            }
            .padding(.bottom, 20)
        }
        .padding()
        .navigationTitle("Perfil")
    }
}
