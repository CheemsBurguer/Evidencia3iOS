import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var session: SessionStore

    var body: some View {
        TabView {
            NavigationStack {
                PerfilView()
            }
            .tabItem { Label("Perfil", systemImage: "person.fill") }

            NavigationStack {
                JuegosMenuView()
            }
            .tabItem { Label("Juegos", systemImage: "gamecontroller.fill") }

            NavigationStack {
                TiendasMenuView()
            }
            .tabItem { Label("Tiendas", systemImage: "cart.fill") }

            NavigationStack {
                ListasMenuView()
            }
            .tabItem { Label("Listas", systemImage: "list.bullet") }

            NavigationStack {
                HerramientasMenuView()
            }
            .tabItem { Label("Herramientas", systemImage: "wrench.and.screwdriver.fill") }
        }
    }
}
