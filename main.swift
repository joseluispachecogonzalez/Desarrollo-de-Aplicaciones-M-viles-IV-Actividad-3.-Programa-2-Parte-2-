import Foundation

class CajeroAutomatico {
    var saldo: Double = 0.0
    var aux: String = ""
    var opcionIngresada: String = ""

    // Realizar depósito
    func deposito() {
        print("Ingrese la cantidad a depositar:\n")
        aux = readLine()!
        opcionIngresada = aux
        if let cantidad = Double(opcionIngresada), cantidad > 0 {
            saldo += cantidad
            print("Depósito de: $\(String(format: "%.2f", cantidad)) realizado con éxito.\n")
            print("Su saldo es de: $\(String(format: "%.2f", saldo))\n")
        } else {
            print("Ingrese una cantidad válida.\n")
        }
    }

    // Realizar retiro
    func retiro() {
        if saldo <= 0 {
            print("No cuenta con saldo suficiente para realizar un retiro.\n")
        } else {
            print("Ingrese la cantidad a retirar:\n")
            aux = readLine()!
            opcionIngresada = aux
            if let cantidad = Double(opcionIngresada), cantidad > 0 {
                if cantidad <= saldo {
                    saldo -= cantidad
                    print("Retiro de: $\(String(format: "%.2f", cantidad)) realizado con éxito.\n")
                    print("Su saldo es de: $\(String(format: "%.2f", saldo))\n")
                } else {
                    print("Saldo insuficiente para completar la operación.\n")
                }
            } else {
                
                print("Ingrese una cantidad válida.\n")
            }
        }
    }

    // Consultar saldo
    func consultarSaldo() {
        print("Su saldo actual es: $\(String(format: "%.2f", saldo))\n")
    }

 
    func preguntarContinuar() {
        repeat {
            print("\n¿Desea continuar con otra operación? (SI/NO)")
            aux = readLine()!
            opcionIngresada = aux
            if opcionIngresada == "no" || opcionIngresada == "NO" ||
               opcionIngresada == "n"  || opcionIngresada == "N"  ||
               opcionIngresada == "No" || opcionIngresada == "nO" {
                print("Cerrando sesión, gracias por su visita.")
                opcionIngresada = "4"
                break
            } else if opcionIngresada == "si" || opcionIngresada == "SI" ||
                      opcionIngresada == "s"  || opcionIngresada == "S"  ||
                      opcionIngresada == "Si" || opcionIngresada == "sI" {
                opcionIngresada = ""
                break
            } else {
                print("Responda Si o No por favor.\n")
            }
        } while true
    }

    // Función principal del menú
    func iniciar() {
        repeat {
            print("""
            Bienvenido a Banco Mexicano
            1. Depositar efectivo
            2. Retirar efectivo
            3. Consultar saldo
            4. Salir
            """)
            print("\nIngrese una opción:")
            aux = readLine()!
            opcionIngresada = aux

            switch opcionIngresada {
            case "1":
                deposito()
                preguntarContinuar()
            case "2":
                retiro()
                preguntarContinuar()
            case "3":
                consultarSaldo()
                preguntarContinuar()
            case "4":
                print("Gracias por su visita.")
            default:
                print("Opción inválida.\n")
                opcionIngresada = ""
            }
        } while opcionIngresada != "4"
    }
}


let cajero = CajeroAutomatico()
cajero.iniciar()
