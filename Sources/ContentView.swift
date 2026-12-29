import SwiftUI
import UIKit

struct ContentView: View {
    var body: some View {
        TabView {
            HomeTabView()
                .tabItem {
                    Label("Inicio", systemImage: "sparkles")
                }

            TasksTabView()
                .tabItem {
                    Label("Tareas", systemImage: "checklist")
                }

            SettingsTabView()
                .tabItem {
                    Label("Ajustes", systemImage: "slider.horizontal.3")
                }
        }
    }
}

// MARK: - Tab 1: Inicio (Contador + Haptics + Info del iPhone)
struct HomeTabView: View {
    @AppStorage("tapCount") private var count: Int = 0
    @State private var isBouncing = false
    @State private var batteryLevel: Int = -1

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Banner superior
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "swift")
                                .font(.title2.bold())
                            Text("SwiftUI Nativo")
                                .font(.headline)
                            Spacer()
                            Text("iOS")
                                .font(.caption.bold())
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(.white.opacity(0.2))
                                .clipShape(Capsule())
                        }
                        Text("¡Hola desde tu iPhone!")
                            .font(.title.bold())
                        Text("Creada en Windows y compilada en la nube con GitHub Actions.")
                            .font(.subheadline)
                            .opacity(0.9)
                    }
                    .foregroundStyle(.white)
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        LinearGradient(
                            colors: [.blue, .indigo, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                    .shadow(color: .indigo.opacity(0.25), radius: 10, y: 6)

                    // Tarjeta interactiva con vibración Taptic Engine
                    VStack(spacing: 16) {
                        Text("Contador con Taptic Engine")
                            .font(.headline)
                            .foregroundStyle(.secondary)

                        Text("\(count)")
                            .font(.system(size: 64, weight: .bold, design: .rounded))
                            .contentTransition(.numericText())
                            .scaleEffect(isBouncing ? 1.15 : 1.0)

                        HStack(spacing: 14) {
                            Button {
                                triggerHaptic(.medium)
                                withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
                                    count += 1
                                    isBouncing = true
                                }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                                    withAnimation { isBouncing = false }
                                }
                            } label: {
                                Label("Sumar +1", systemImage: "plus.circle.fill")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 14)
                            }
                            .buttonStyle(.borderedProminent)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                            Button(role: .destructive) {
                                triggerHaptic(.light)
                                withAnimation { count = 0 }
                            } label: {
                                Image(systemName: "arrow.counterclockwise")
                                    .font(.headline)
                                    .padding(14)
                            }
                            .buttonStyle(.bordered)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    }
                    .padding(20)
                    .background(.regularMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

                    // Tarjeta de diagnóstico real del dispositivo
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Tu Dispositivo", systemImage: "iphone")
                            .font(.headline)

                        Divider()

                        DeviceInfoRow(title: "Modelo", value: UIDevice.current.model)
                        DeviceInfoRow(title: "Sistema", value: "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)")
                        DeviceInfoRow(
                            title: "Batería",
                            value: batteryLevel >= 0 ? "\(batteryLevel)%" : "N/D"
                        )
                    }
                    .padding(20)
                    .background(.regularMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                }
                .padding()
            }
            .navigationTitle("Mi App Swift")
            .onAppear {
                UIDevice.current.isBatteryMonitoringEnabled = true
                let level = UIDevice.current.batteryLevel
                batteryLevel = level >= 0 ? Int(level * 100) : -1
            }
        }
    }

    private func triggerHaptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}

struct DeviceInfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
        .font(.subheadline)
    }
}

// MARK: - Tab 2: Tareas persistentes
struct TodoItem: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var isDone: Bool = false
}

struct TasksTabView: View {
    @AppStorage("savedTodos") private var savedTodosData: Data = Data()
    @State private var items: [TodoItem] = []
    @State private var newTaskTitle: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack(spacing: 10) {
                    TextField("Nueva tarea rápida...", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                        .submitLabel(.done)
                        .onSubmit(addTask)

                    Button(action: addTask) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding()

                if items.isEmpty {
                    VStack(spacing: 12) {
                        Spacer()
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 50))
                            .foregroundStyle(.secondary)
                        Text("Sin tareas pendientes")
                            .font(.headline)
                        Text("Agrega una arriba; se guarda directo en tu iPhone.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        Spacer()
                    }
                    .padding()
                } else {
                    List {
                        ForEach($items) { $item in
                            Button {
                                let gen = UISelectionFeedbackGenerator()
                                gen.selectionChanged()
                                item.isDone.toggle()
                                saveTodos()
                            } label: {
                                HStack {
                                    Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(item.isDone ? .green : .secondary)
                                        .font(.title3)
                                    Text(item.title)
                                        .strikethrough(item.isDone)
                                        .foregroundStyle(item.isDone ? .secondary : .primary)
                                }
                            }
                        }
                        .onDelete { offsets in
                            items.remove(atOffsets: offsets)
                            saveTodos()
                        }
                    }
                }
            }
            .navigationTitle("Tareas")
            .onAppear(perform: loadTodos)
        }
    }

    private func addTask() {
        let trimmed = newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        items.insert(TodoItem(title: trimmed), at: 0)
        newTaskTitle = ""
        saveTodos()
    }

    private func loadTodos() {
        if let decoded = try? JSONDecoder().decode([TodoItem].self, from: savedTodosData) {
            items = decoded
        } else {
            items = [
                TodoItem(title: "Instalar mi primera app Swift en iPhone 12", isDone: true),
                TodoItem(title: "Probar vibración Taptic Engine", isDone: false),
                TodoItem(title: "Cambiar el color de acento en Ajustes", isDone: false)
            ]
            saveTodos()
        }
    }

    private func saveTodos() {
        if let encoded = try? JSONEncoder().encode(items) {
            savedTodosData = encoded
        }
    }
}

// MARK: - Tab 3: Ajustes
struct SettingsTabView: View {
    @AppStorage("appTheme") private var appTheme: String = "system"
    @AppStorage("accentChoice") private var accentChoice: String = "blue"

    private let accents: [(id: String, name: String, color: Color)] = [
        ("blue", "Azul", .blue),
        ("purple", "Morado", .purple),
        ("orange", "Naranja", .orange),
        ("green", "Verde", .green),
        ("pink", "Rosa", .pink)
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Apariencia") {
                    Picker("Tema", selection: $appTheme) {
                        Text("Sistema").tag("system")
                        Text("Claro").tag("light")
                        Text("Oscuro").tag("dark")
                    }
                    .pickerStyle(.segmented)
                }

                Section("Color de acento") {
                    HStack(spacing: 14) {
                        ForEach(accents, id: \.id) { item in
                            Button {
                                accentChoice = item.id
                            } label: {
                                Circle()
                                    .fill(item.color)
                                    .frame(width: 34, height: 34)
                                    .overlay(
                                        Circle()
                                            .strokeBorder(.primary, lineWidth: accentChoice == item.id ? 3 : 0)
                                            .padding(-4)
                                    )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(item.name)
                        }
                    }
                    .padding(.vertical, 6)
                }

                Section("Acerca de") {
                    LabeledContent("Versión", value: "1.0.0")
                    LabeledContent("Lenguaje", value: "Swift + SwiftUI")
                    LabeledContent("Compilación", value: "GitHub Actions (macOS)")
                }
            }
            .navigationTitle("Ajustes")
        }
    }
}

#Preview {
    ContentView()
}
