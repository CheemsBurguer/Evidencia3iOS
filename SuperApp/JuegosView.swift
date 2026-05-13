import SwiftUI

// MARK: - Juegos Menu
struct JuegosMenuView: View {
    var body: some View {
        List {
            NavigationLink(destination: MasterDeColoresView()) {
                Label("Master de Colores", systemImage: "paintpalette.fill")
            }
        }
        .navigationTitle("Juegos")
        .listStyle(.insetGrouped)
    }
}

// MARK: - Master de Colores (Act3)
struct ColorOption: Identifiable {
    let id = UUID()
    let nombre: String
    let color: Color
}

struct MasterDeColoresView: View {
    let banco: [ColorOption] = [
        ColorOption(nombre: "ROJO", color: .red),
        ColorOption(nombre: "AZUL", color: .blue),
        ColorOption(nombre: "VERDE", color: .green),
        ColorOption(nombre: "NARANJA", color: .orange),
        ColorOption(nombre: "MORADO", color: .purple),
        ColorOption(nombre: "AMARILLO", color: .yellow),
        ColorOption(nombre: "NEGRO", color: .black),
        ColorOption(nombre: "CIAN", color: .cyan)
    ]

    @State private var botonesVisibles: [ColorOption] = []
    @State private var juegoIniciado = false
    @State private var juegoTerminado = false
    @State private var puntuacion = 0
    @State private var vidas = 3
    @State private var tiempoRestante: CGFloat = 1.0
    @State private var textoPalabra = ""
    @State private var colorTinta: Color = .black
    @State private var respuestaCorrecta = ""
    @State private var animEscala: CGFloat = 1.0
    @State private var animShake: CGFloat = 0

    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            if !juegoIniciado {
                VStack(spacing: 20) {
                    Text("🎨").font(.system(size: 80))
                    Text("Master de Colores").font(.largeTitle).fontWeight(.black)
                    Button("EMPEZAR") { iniciarJuego() }
                        .buttonStyle(.borderedProminent).controlSize(.large)
                }
            } else if juegoTerminado {
                VStack(spacing: 20) {
                    Text("¡SE ACABÓ!").font(.largeTitle).foregroundColor(.red).bold()
                    Text("Puntos Finales: \(puntuacion)").font(.title)
                    Button("Jugar de nuevo") { iniciarJuego() }.buttonStyle(.borderedProminent)
                }
            } else {
                VStack {
                    HStack {
                        Text("Vidas: \(vidas)").foregroundColor(.red).bold()
                        Spacer()
                        Text("Puntos: \(puntuacion)").bold()
                    }.padding()

                    ProgressView(value: tiempoRestante)
                        .tint(tiempoRestante > 0.3 ? .green : .red)
                        .padding(.horizontal)

                    Spacer()
                    Text(textoPalabra)
                        .font(.system(size: 60, weight: .black))
                        .foregroundColor(colorTinta)
                        .scaleEffect(animEscala)
                        .offset(x: animShake)
                    Spacer()

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                        ForEach(botonesVisibles) { opcion in
                            Button(action: { verificar(opcion) }) {
                                Text(opcion.nombre).bold()
                                    .frame(maxWidth: .infinity).frame(height: 70)
                                    .background(Color(.systemGray6)).cornerRadius(15)
                            }
                        }
                    }.padding()
                }
            }
        }
        .navigationTitle("Juegos")
        .onReceive(timer) { _ in gestionarTiempo() }
    }

    func iniciarJuego() {
        puntuacion = 0; vidas = 3; juegoTerminado = false; juegoIniciado = true; nuevaRonda()
    }

    func nuevaRonda() {
        tiempoRestante = 1.0
        let correcta = banco.randomElement()!
        colorTinta = correcta.color
        respuestaCorrecta = correcta.nombre
        textoPalabra = banco.randomElement()!.nombre
        botonesVisibles = ([correcta] + banco.filter({ $0.id != correcta.id }).shuffled().prefix(3)).shuffled()

        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { animEscala = 1.3 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation { animEscala = 1.0 }
        }
    }

    func verificar(_ opcion: ColorOption) {
        if opcion.nombre == respuestaCorrecta {
            puntuacion += 10
            nuevaRonda()
        } else {
            fallar()
        }
    }

    func fallar() {
        withAnimation(.default) { animShake = 15 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            animShake = 0
            vidas -= 1
            if vidas <= 0 { juegoTerminado = true } else { nuevaRonda() }
        }
    }

    func gestionarTiempo() {
        if juegoIniciado && !juegoTerminado {
            if tiempoRestante > 0 { tiempoRestante -= 0.007 } else { fallar() }
        }
    }
}
