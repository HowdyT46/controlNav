
import SwiftUI

struct PantallaInicioSesion: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Text("Bienvenido")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.green)

                Image(systemName: "leaf.circle.fill")
                    .resizable()
                    .frame(width: 120, height: 120)
                    .foregroundColor(.green)

                NavigationLink(destination: PantallaLogin()) {
                    Text("Iniciar Sesión")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                NavigationLink(destination: PantallaSingUp()) {
                    Text("Crear Cuenta")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green.opacity(0.5))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Acceso")
        }
    }
}
