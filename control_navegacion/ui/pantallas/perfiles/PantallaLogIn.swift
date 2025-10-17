
import SwiftUI

struct PantallaLogin: View {
    @State private var email: String = ""
    @State private var password: String = ""

    @EnvironmentObject var gestorSesion: GestorSesion
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Text("Iniciar Sesión")
                .font(.title)
                .foregroundColor(.green)

            TextField("Correo electrónico", text: $email)
                .keyboardType(.emailAddress)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Contraseña", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button("Entrar") {
                // Para demo: simplemente "loguea" si hay correo y pass
                if !email.isEmpty && !password.isEmpty {
                    gestorSesion.iniciarSesion(nombre: "Usuario", email: email)
                    dismiss()
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)

            Spacer()
        }
        .padding()
        .navigationTitle("Login")
    }
}
