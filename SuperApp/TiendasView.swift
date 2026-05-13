import SwiftUI

// MARK: - Tiendas Menu
struct TiendasMenuView: View {
    var body: some View {
        List {
            NavigationLink(destination: Act8PizzaEntry()) {
                Label("Pizza Shop", systemImage: "fork.knife")
            }
            NavigationLink(destination: WineRegistrationView()) {
                Label("Wine Store", systemImage: "wineglass.fill")
            }
        }
        .navigationTitle("Tiendas")
        .listStyle(.insetGrouped)
    }
}

// MARK: - PIZZA SHOP (Act8)
class CartModel: ObservableObject {
    @Published var items: [String] = []
    func addItem(_ item: String) { items.append(item) }
}

struct Act8PizzaEntry: View {
    @StateObject var cart = CartModel()
    var body: some View {
        Act8PizzaMenuView().environmentObject(cart)
    }
}

struct Act8PizzaMenuView: View {
    @EnvironmentObject var cart: CartModel
    let pizzas = ["Margarita", "Pepperoni", "Vegetariana", "Hawaiana", "Personalizar pizza"]

    var body: some View {
        List(pizzas, id: \.self) { pizza in
            NavigationLink(pizza) {
                if pizza == "Personalizar pizza" {
                    Act8CustomView().environmentObject(cart)
                } else {
                    Act8DetailView(name: pizza).environmentObject(cart)
                }
            }
        }
        .navigationTitle("Pizza Menu")
        .toolbar {
            NavigationLink(destination: Act8CartView().environmentObject(cart)) {
                Image(systemName: "cart.fill")
            }
        }
    }
}

struct Act8DetailView: View {
    var name: String
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack(spacing: 20) {
            Text(name).font(.largeTitle)
            Button("Añadir al Carrito") { cart.addItem(name) }
                .buttonStyle(.borderedProminent)
        }
        .navigationTitle(name)
    }
}

struct Act8CustomView: View {
    @State private var extra = false
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack(spacing: 20) {
            Toggle("Ingredientes Extra", isOn: $extra).padding()
            Button("Añadir al Carrito") {
                cart.addItem(extra ? "Personalizada + Extra" : "Personalizada")
            }.buttonStyle(.borderedProminent)
        }
        .navigationTitle("Personalizar")
    }
}

struct Act8CartView: View {
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack {
            List(cart.items, id: \.self) { Text($0) }
            NavigationLink("Pagar", destination: Act8PaymentView().environmentObject(cart))
                .buttonStyle(.borderedProminent).padding()
        }.navigationTitle("Carrito")
    }
}

struct Act8PaymentView: View {
    @State private var paid = false
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack(spacing: 20) {
            if paid {
                Text("¡Pedido Confirmado!").font(.largeTitle).foregroundColor(.green)
            } else {
                TextField("Nombre", text: .constant("")).textFieldStyle(.roundedBorder)
                Button("Confirmar Pago") {
                    paid = true
                    cart.items.removeAll()
                }.buttonStyle(.borderedProminent)
            }
        }.padding().navigationTitle("Pago")
    }
}

// MARK: - WINE STORE (Act12)
struct Vino: Identifiable {
    let id = UUID()
    let nombre: String
    let tipo: String
    let precio: Double
}

class WineAppState: ObservableObject {
    @Published var nombre = ""
    @Published var email = ""
    @Published var fechaNacimiento = Date()
    @Published var tieneCondicionMedica = false
    @Published var carrito: [Vino] = []

    var esMayorDeEdad: Bool {
        let edad = Calendar.current.dateComponents([.year], from: fechaNacimiento, to: Date()).year ?? 0
        return edad >= 18
    }
    var esElegible: Bool { esMayorDeEdad && !tieneCondicionMedica }
    var totalCarrito: Double { carrito.reduce(0) { $0 + $1.precio } }
}

struct WineRegistrationView: View {
    @StateObject var state = WineAppState()
    @State private var irATienda = false

    var body: some View {
        NavigationStack {
            WinePaso1View(irATienda: $irATienda)
                .environmentObject(state)
                .navigationDestination(isPresented: $irATienda) {
                    WineTiendaView()
                        .environmentObject(state)
                }
        }
    }
}

struct WinePaso1View: View {
    @EnvironmentObject var state: WineAppState
    @Binding var irATienda: Bool

    var body: some View {
        Form {
            Section(header: Text("Información Personal")) {
                TextField("Nombre", text: $state.nombre)
                TextField("Email", text: $state.email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                DatePicker("Nacimiento", selection: $state.fechaNacimiento, displayedComponents: .date)
            }
            NavigationLink("Siguiente") {
                WinePaso2View(irATienda: $irATienda).environmentObject(state)
            }
            .disabled(state.nombre.isEmpty || state.email.isEmpty)
        }
        .navigationTitle("Registro - Wine Store")
    }
}

struct WinePaso2View: View {
    @EnvironmentObject var state: WineAppState
    @Binding var irATienda: Bool
    @State private var mostrarAlerta = false

    var body: some View {
        Form {
            Section(header: Text("Validación de Salud")) {
                Toggle("¿Tiene alguna condición médica?", isOn: $state.tieneCondicionMedica)
                    .tint(.red)
            }
            Button {
                if state.esElegible {
                    irATienda = true
                } else {
                    mostrarAlerta = true
                }
            } label: {
                Text("Obtener Cupón y Entrar")
                    .bold().frame(maxWidth: .infinity).padding()
                    .background(Color.blue).foregroundColor(.white).cornerRadius(10)
            }
            .buttonStyle(.plain)
        }
        .navigationTitle("Paso 2")
        .alert("Acceso Restringido", isPresented: $mostrarAlerta) {
            Button("Cerrar", role: .cancel) {}
        } message: {
            if !state.esMayorDeEdad {
                Text("Debes ser mayor de 18 años.")
            } else {
                Text("Tu salud es prioridad. No puedes comprar alcohol con esta condición.")
            }
        }
    }
}

struct WineTiendaView: View {
    @EnvironmentObject var state: WineAppState
    let vinos = [
        Vino(nombre: "Tinto Reserva", tipo: "Tinto", precio: 450.0),
        Vino(nombre: "Blanco Joven", tipo: "Blanco", precio: 320.0),
        Vino(nombre: "Rosado Dulce", tipo: "Rosado", precio: 280.0),
        Vino(nombre: "Espumoso Imperial", tipo: "Cava", precio: 600.0)
    ]

    var body: some View {
        List(vinos) { vino in
            HStack {
                VStack(alignment: .leading) {
                    Text(vino.nombre).font(.headline)
                    Text(vino.tipo).font(.subheadline).foregroundColor(.secondary)
                    Text("$\(vino.precio, specifier: "%.2f")").bold()
                }
                Spacer()
                Button { state.carrito.append(vino) } label: {
                    Image(systemName: "plus.circle.fill").font(.title)
                }
            }
        }
        .navigationTitle("Tienda")
        .toolbar {
            NavigationLink(destination: WineCarritoView().environmentObject(state)) {
                HStack {
                    Image(systemName: "cart.fill")
                    Text("\(state.carrito.count)")
                }
            }
        }
    }
}

struct WineCarritoView: View {
    @EnvironmentObject var state: WineAppState
    @State private var mostrarFinal = false

    var body: some View {
        VStack {
            if state.carrito.isEmpty {
                Text("Carrito vacío").foregroundColor(.secondary)
            } else {
                List {
                    ForEach(state.carrito) { vino in
                        HStack {
                            Text(vino.nombre)
                            Spacer()
                            Text("$\(vino.precio, specifier: "%.2f")")
                        }
                    }
                    .onDelete { state.carrito.remove(atOffsets: $0) }
                    Text("Total con 15% Desc: $\(state.totalCarrito * 0.85, specifier: "%.2f")")
                        .bold().foregroundColor(.green)
                }
                Button("Finalizar") { mostrarFinal = true }
                    .padding().buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("Carrito")
        .sheet(isPresented: $mostrarFinal) { WineFinalView().environmentObject(state) }
    }
}

struct WineFinalView: View {
    @EnvironmentObject var state: WineAppState
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack(spacing: 20) {
            Text("¡Éxito \(state.nombre)!").font(.title).bold()
            Text("Pedido #\(Int.random(in: 1000...9999))")
            Button("Volver") {
                state.carrito.removeAll()
                dismiss()
            }
        }
    }
}
