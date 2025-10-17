
import SwiftUI
import Foundation


class GestorSesion: ObservableObject {
    @Published var usuarioActual: Usuario? = nil
    @Published var estaAutenticado: Bool = false

    func iniciarSesion(nombre: String, email: String) {
        usuarioActual = Usuario(nombre: nombre, email: email)
        estaAutenticado = true
    }

    func cerrarSesion() {
        usuarioActual = nil
        estaAutenticado = false
    }
}

struct Usuario: Identifiable {
    let id = UUID()
    var nombre: String
    var email: String
}

struct PantallaPerfil: View {
    @EnvironmentObject var gestorSesion: GestorSesion

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.green)

            if let usuario = gestorSesion.usuarioActual {
                Text("Nombre: \(usuario.nombre)")
                Text("Correo: \(usuario.email)")
            } else {
                Text("No has iniciado sesión.")
                    .foregroundColor(.red)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Perfil")
    }
}


#Preview {
    PantallaPerfil()
}

