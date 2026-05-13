import SwiftUI
import UIKit

// MARK: - Listas Menu
struct ListasMenuView: View {
    var body: some View {
        List {
            NavigationLink(destination: TareasRepresentable()) {
                Label("Lista de Tareas", systemImage: "checklist")
            }
            NavigationLink(destination: ChalanListView()) {
                Label("Chalanes Pro", systemImage: "person.3.fill")
            }
            NavigationLink(destination: EmojiDictionaryView()) {
                Label("Emoji Dictionary", systemImage: "face.smiling.fill")
            }
        }
        .navigationTitle("Listas & Datos")
        .listStyle(.insetGrouped)
    }
}

// MARK: - LISTA DE TAREAS (Act4 - UIKit)
struct TareasRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> TareasViewController { TareasViewController() }
    func updateUIViewController(_ uiViewController: TareasViewController, context: Context) {}
}

struct Tarea {
    var nombre: String
    var completada: Bool
}

class TareasViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var items: [Tarea] = []
    let table = UITableView()
    let field = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Lista de Tareas"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    func setupUI() {
        field.placeholder = "Escribe una tarea..."
        field.borderStyle = .roundedRect

        let btn = UIButton(type: .system)
        btn.setTitle("Añadir", for: .normal)
        btn.addTarget(self, action: #selector(add), for: .touchUpInside)

        table.delegate = self
        table.dataSource = self
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")

        let header = UIStackView(arrangedSubviews: [field, btn])
        header.spacing = 10
        header.translatesAutoresizingMaskIntoConstraints = false
        table.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(header)
        view.addSubview(table)

        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            header.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            header.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            table.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 10),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            table.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    @objc func add() {
        if let t = field.text, !t.isEmpty {
            items.append(Tarea(nombre: t, completada: false))
            table.reloadData()
            field.text = ""
            view.endEditing(true)
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { items.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let item = items[indexPath.row]
        cell.textLabel?.text = item.nombre
        cell.accessoryType = item.completada ? .checkmark : .none
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        items[indexPath.row].completada.toggle()
        tableView.reloadData()
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            items.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
}

// MARK: - CHALANES PRO (Act10)
struct Chalan: Identifiable {
    let id = UUID()
    let nombre: String
    let cuadrilla: String
    let especialidad: String
    let region: String
    let icono: String
    let murosConstruidos: Int
    let mezclasHechas: Int
    let obrasTerminadas: Int
    let horasExtra: Int
    let nacimiento: String
    let ciudadNatal: String
    let debut: String
    let patron: String
    let velCarretilla: String
    let fuerza: String
    let precisionNivel: String
    let aguanteSol: String
    let altura: String
    let herramientaFavorita: String
    let edad: Int
    let sueldoDia: String
}

let listaChalanes = [
    Chalan(nombre: "Don Pepe", cuadrilla: "Constructora El Rayo", especialidad: "Maistro Albañil", region: "🇲🇽 CDMX", icono: "chalan1", murosConstruidos: 154, mezclasHechas: 890, obrasTerminadas: 45, horasExtra: 1200, nacimiento: "12 May 1975", ciudadNatal: "Puebla, MX", debut: "1992 (Ayudante)", patron: "Ing. García", velCarretilla: "15 km/h", fuerza: "9.5/10", precisionNivel: "99%", aguanteSol: "Máximo", altura: "1.70 m", herramientaFavorita: "Cuchara de Plata", edad: 48, sueldoDia: "$800 MXN"),
    Chalan(nombre: "El Chino", cuadrilla: "Obras Los Compas", especialidad: "Chalán de Primera", region: "🇲🇽 Jalisco", icono: "chalan2", murosConstruidos: 45, mezclasHechas: 2500, obrasTerminadas: 12, horasExtra: 3400, nacimiento: "20 Ago 1998", ciudadNatal: "Guadalajara", debut: "2016 (Mezclero)", patron: "Don Beto", velCarretilla: "35 km/h", fuerza: "8.0/10", precisionNivel: "85%", aguanteSol: "Legendario", altura: "1.78 m", herramientaFavorita: "Pala Truper", edad: 25, sueldoDia: "$450 MXN"),
    Chalan(nombre: "Kevin 'El Rayo'", cuadrilla: "Independiente", especialidad: "Acabados Finos", region: "🇲🇽 EdoMex", icono: "chalan3", murosConstruidos: 12, mezclasHechas: 150, obrasTerminadas: 8, horasExtra: 450, nacimiento: "05 Ene 2003", ciudadNatal: "Ecatepec", debut: "2021 (Pintor)", patron: "Él mismo", velCarretilla: "40 km/h", fuerza: "6.5/10", precisionNivel: "95%", aguanteSol: "Medio", altura: "1.82 m", herramientaFavorita: "Brocha Gorda", edad: 21, sueldoDia: "$550 MXN")
]

struct ChalanListView: View {
    var body: some View {
        ZStack {
            Color(UIColor.systemGroupedBackground).ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    ForEach(listaChalanes) { chalan in
                        NavigationLink(destination: DetalleChalanView(chalan: chalan)) {
                            ChalanCard(chalan: chalan)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
        }
        .navigationTitle("Chalanes Pro")
    }
}

struct ChalanCard: View {
    let chalan: Chalan
    var body: some View {
        HStack(spacing: 15) {
            Image(chalan.icono)
                .resizable().aspectRatio(contentMode: .fill)
                .frame(width: 70, height: 70).clipped().cornerRadius(15)
            VStack(alignment: .leading) {
                Text(chalan.nombre).font(.headline).foregroundColor(.primary)
                Text(chalan.cuadrilla).font(.subheadline).foregroundColor(.secondary)
                Text(chalan.especialidad).font(.caption).foregroundColor(.blue)
            }
            Spacer()
            Text(chalan.region).font(.caption).padding(6)
                .background(Color.blue.opacity(0.1)).cornerRadius(10)
        }
        .padding().background(Color.white).cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}

struct DetalleChalanView: View {
    let chalan: Chalan
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ZStack(alignment: .bottomLeading) {
                    LinearGradient(gradient: Gradient(colors: [Color.black.opacity(0.9), Color.blue.opacity(0.7)]),
                                   startPoint: .top, endPoint: .bottom)
                        .frame(height: 220)

                    VStack(alignment: .leading, spacing: 0) {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .bold)).foregroundColor(.black)
                                .padding(10).background(Circle().fill(Color.white))
                        }
                        .padding(.leading, 20).padding(.top, 50)
                        Spacer()
                        HStack(alignment: .center, spacing: 15) {
                            Image(chalan.icono).resizable().aspectRatio(contentMode: .fill)
                                .frame(width: 100, height: 100).clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 3)).shadow(radius: 5)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(chalan.nombre).font(.system(size: 28, weight: .bold)).foregroundColor(.white)
                                Text(chalan.cuadrilla).font(.subheadline).foregroundColor(.white.opacity(0.9))
                                HStack {
                                    Text(chalan.especialidad); Text("•"); Text("\(chalan.edad) años")
                                }
                                .font(.caption).fontWeight(.medium).foregroundColor(.cyan)
                            }
                        }
                        .padding(.leading, 20).padding(.bottom, 20)
                    }
                }
                .frame(height: 220)

                HStack(spacing: 15) {
                    ChalanStatBox(label: "Muros", value: "\(chalan.murosConstruidos)")
                    ChalanStatBox(label: "Mezclas", value: "\(chalan.mezclasHechas)")
                    ChalanStatBox(label: "Obras", value: "\(chalan.obrasTerminadas)")
                    ChalanStatBox(label: "Hrs Extra", value: "\(chalan.horasExtra)")
                }.padding(.horizontal)

                VStack(spacing: 10) {
                    DisclosureGroup("📜 Biografía") {
                        VStack(spacing: 10) {
                            ChalanDetailRow(title: "Nacimiento", value: chalan.nacimiento)
                            ChalanDetailRow(title: "Ciudad Natal", value: chalan.ciudadNatal)
                            ChalanDetailRow(title: "Primer Cuchara", value: chalan.debut)
                            ChalanDetailRow(title: "Patrón actual", value: chalan.patron)
                        }.padding(.top)
                    }.padding().background(Color.white).cornerRadius(15)

                    DisclosureGroup("📊 Habilidades de Obra") {
                        VStack(spacing: 10) {
                            ChalanDetailRow(title: "Vel. Carretilla", value: chalan.velCarretilla)
                            ChalanDetailRow(title: "Fuerza Bruta", value: chalan.fuerza)
                            ChalanDetailRow(title: "Precisión Nivel", value: chalan.precisionNivel)
                            ChalanDetailRow(title: "Aguante al Sol", value: chalan.aguanteSol)
                        }.padding(.top)
                    }.padding().background(Color.white).cornerRadius(15)

                    DisclosureGroup("👷 Físico y Contrato") {
                        VStack(spacing: 10) {
                            ChalanDetailRow(title: "Altura", value: chalan.altura)
                            ChalanDetailRow(title: "Herramienta", value: chalan.herramientaFavorita)
                            ChalanDetailRow(title: "Sueldo / Día", value: chalan.sueldoDia)
                        }.padding(.top)
                    }.padding().background(Color.white).cornerRadius(15)
                }.padding(.horizontal)
            }
        }
        .ignoresSafeArea()
        .background(Color(UIColor.systemGroupedBackground))
        .navigationBarHidden(true)
    }
}

struct ChalanStatBox: View {
    let label: String; let value: String
    var body: some View {
        VStack {
            Text(value).font(.headline).bold()
            Text(label).font(.caption2).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 10)
        .background(Color.white).cornerRadius(12)
    }
}

struct ChalanDetailRow: View {
    let title: String; let value: String
    var body: some View {
        HStack {
            Text(title).foregroundColor(.secondary)
            Spacer()
            Text(value).bold()
        }.font(.subheadline)
    }
}

// MARK: - EMOJI DICTIONARY (Act11)
struct Emoji: Codable, Identifiable {
    var id = UUID()
    var symbol: String
    var name: String
    var description: String
    var usage: String

    static var archiveURL: URL {
        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent("emojis").appendingPathExtension("plist")
    }

    static func sampleEmojis() -> [Emoji] {
        return [
            Emoji(symbol: "😀", name: "Grinning Face", description: "A typical smiley face.", usage: "happiness"),
            Emoji(symbol: "😍", name: "Heart Eyes", description: "A smiley face with hearts for eyes.", usage: "love"),
            Emoji(symbol: "🧑‍💻", name: "Developer", description: "A person working on a MacBook.", usage: "coding")
        ]
    }
}

class EmojiStore: ObservableObject {
    @Published var emojis: [Emoji] = [] {
        didSet { saveToFile() }
    }

    init() { loadFromFile() }

    func saveToFile() {
        let encoder = PropertyListEncoder()
        if let data = try? encoder.encode(emojis) {
            try? data.write(to: Emoji.archiveURL, options: .noFileProtection)
        }
    }

    func loadFromFile() {
        let decoder = PropertyListDecoder()
        if let data = try? Data(contentsOf: Emoji.archiveURL),
           let decoded = try? decoder.decode([Emoji].self, from: data) {
            self.emojis = decoded
        } else {
            self.emojis = Emoji.sampleEmojis()
        }
    }
}

struct EmojiDictionaryView: View {
    @StateObject var store = EmojiStore()
    @State private var showingAddSheet = false

    var body: some View {
        List {
            ForEach(store.emojis) { emoji in
                HStack {
                    Text(emoji.symbol).font(.largeTitle)
                    VStack(alignment: .leading) {
                        Text(emoji.name).font(.headline)
                        Text(emoji.description).font(.subheadline).foregroundColor(.secondary)
                    }
                }
            }
            .onDelete { store.emojis.remove(atOffsets: $0) }
        }
        .navigationTitle("Emoji Dictionary")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { showingAddSheet = true } label: { Image(systemName: "plus") }
            }
            ToolbarItem(placement: .navigationBarLeading) { EditButton() }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddEmojiView(store: store)
        }
    }
}

struct AddEmojiView: View {
    @ObservedObject var store: EmojiStore
    @Environment(\.dismiss) var dismiss
    @State private var symbol = ""
    @State private var name = ""
    @State private var description = ""
    @State private var usage = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Emoji Info") {
                    TextField("Symbol", text: $symbol)
                    TextField("Name", text: $name)
                    TextField("Description", text: $description)
                    TextField("Usage", text: $usage)
                }
            }
            .navigationTitle("Add Emoji")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        store.emojis.append(Emoji(symbol: symbol, name: name, description: description, usage: usage))
                        dismiss()
                    }
                    .disabled(symbol.isEmpty || name.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
