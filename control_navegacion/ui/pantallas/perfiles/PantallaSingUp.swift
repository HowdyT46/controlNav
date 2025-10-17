
import SwiftUI

struct PantallaSingUp: View {
    @State private var nombre: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmarPassword: String = ""

    @EnvironmentObject var gestorSesion: GestorSesion
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Text("Crear Cuenta")
                .font(.title)
                .foregroundColor(.green)

            TextField("Nombre completo", text: $nombre)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            TextField("Correo electrónico", text: $email)
                .keyboardType(.emailAddress)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Contraseña", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Confirmar contraseña", text: $confirmarPassword)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button("Registrarse") {
                if password == confirmarPassword && !email.isEmpty && !nombre.isEmpty {
                    gestorSesion.iniciarSesion(nombre: nombre, email: email)
                    dismiss()
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green.opacity(0.8))
            .foregroundColor(.white)
            .cornerRadius(10)

            Spacer()
        }
        .padding()
        .navigationTitle("Sign Up")
    }
}

