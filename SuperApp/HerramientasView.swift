import SwiftUI
import UIKit

// MARK: - Herramientas Menu
struct HerramientasMenuView: View {
    var body: some View {
        List {
            NavigationLink(destination: SlidersRepresentable()) {
                Label("Interfaz y Sliders", systemImage: "slider.horizontal.3")
            }
            NavigationLink(destination: CicloDeVidaStartView()) {
                Label("Ciclo de Vida", systemImage: "arrow.triangle.2.circlepath")
            }
        }
        .navigationTitle("Herramientas")
        .listStyle(.insetGrouped)
    }
}

// MARK: - INTERFAZ Y SLIDERS (Act2 - UIKit)
struct SlidersRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> SlidersViewController { SlidersViewController() }
    func updateUIViewController(_ uiViewController: SlidersViewController, context: Context) {}
}

class SlidersViewController: UIViewController {
    let ageLabel = UILabel()
    let imageView = UIImageView()
    let ageSlider = UISlider()
    let opacitySlider = UISlider()
    let scrollView = UIScrollView()
    let contentView = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Interfaz y Sliders"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        imageView.image = UIImage(named: "confirmo")
        imageView.contentMode = .scaleAspectFit
        ageLabel.text = "20"
        ageLabel.textAlignment = .center
        ageLabel.font = .boldSystemFont(ofSize: 30)

        let btnColor = UIButton(type: .system)
        btnColor.setTitle("Cambiar Color BG", for: .normal)
        btnColor.addTarget(self, action: #selector(changeBG), for: .touchUpInside)

        let btnReset = UIButton(type: .system)
        btnReset.setTitle("Resetear", for: .normal)
        btnReset.addTarget(self, action: #selector(resetAll), for: .touchUpInside)

        ageSlider.minimumValue = 0; ageSlider.maximumValue = 100; ageSlider.value = 20
        ageSlider.addTarget(self, action: #selector(ageChanged), for: .valueChanged)

        opacitySlider.minimumValue = 0; opacitySlider.maximumValue = 1; opacitySlider.value = 1
        opacitySlider.addTarget(self, action: #selector(opacityChanged), for: .valueChanged)

        let edadLabel = UILabel()
        edadLabel.text = "Edad"; edadLabel.textAlignment = .center; edadLabel.font = .systemFont(ofSize: 14)
        let opacidadLabel = UILabel()
        opacidadLabel.text = "Opacidad de Imagen"; opacidadLabel.textAlignment = .center; opacidadLabel.font = .systemFont(ofSize: 14)

        let stack = UIStackView(arrangedSubviews: [imageView, ageLabel, edadLabel, ageSlider, opacidadLabel, opacitySlider, btnColor, btnReset])
        stack.axis = .vertical; stack.spacing = 20; stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 40),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            imageView.heightAnchor.constraint(equalToConstant: 150)
        ])
    }

    @objc func changeBG() {
        view.backgroundColor = UIColor(red: .random(in: 0...1), green: .random(in: 0...1), blue: .random(in: 0...1), alpha: 1)
    }
    @objc func ageChanged() { ageLabel.text = "\(Int(ageSlider.value))" }
    @objc func opacityChanged() { imageView.alpha = CGFloat(opacitySlider.value) }
    @objc func resetAll() {
        view.backgroundColor = .systemBackground
        imageView.alpha = 1; ageSlider.value = 20; ageLabel.text = "20"; opacitySlider.value = 1
    }
}

// MARK: - CICLO DE VIDA (Act7)
struct CicloDeVidaStartView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Observa los eventos del ciclo de vida navegando hacia adelante y regresando.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding()
            NavigationLink("Muestra el ciclo de vida", destination: CicloDeVidaMiddleView())
                .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Ciclo de Vida")
    }
}

struct CicloDeVidaMiddleView: View {
    @State private var eventNumber = 1
    @State private var eventText = "Nada ha ocurrido todavía"

    var body: some View {
        VStack(spacing: 16) {
            ScrollView {
                Text(eventText)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(Color(.systemGray6))
            .cornerRadius(12)
            .padding()

            NavigationLink("Ir al final", destination: Text("Regresa y observa los eventos").navigationTitle("Final"))
                .buttonStyle(.bordered)
        }
        .navigationTitle("Ciclo de Vida")
        .onAppear { addEvent(from: "viewDidAppear") }
        .onDisappear { addEvent(from: "viewDidDisappear") }
    }

    func addEvent(from event: String) {
        eventText += "\nEvento \(eventNumber): \(event)"
        eventNumber += 1
    }
}
