# ==============================
# SISTEMA DE INGRESO
# ==============================
def sistema_ingreso():
    print("\n--- SISTEMA DE INGRESO ---")

    cedula = input("Ingrese su cédula (solo números): ")
    nombre = input("Ingrese su nombre: ").lower()
    seccion = input("Ingrese su sección: ")
    lenguaje = input("Lenguaje de desarrollo: ").lower()

    # Datos correctos
    CEDULA_REGISTRADA = "32132527"
    NOMBRE_REGISTRADO = "samuel"
    SECCION_REGISTRADA = "285A1"
    LENGUAJE_REGISTRADO = "python"

    datos_validos = True

    # Validaciones de formato
    if not cedula.isdigit():
        print("Error: La cédula debe contener solo números.")
        datos_validos = False

    if not nombre.replace(" ", "").isalpha():
        print("Error: El nombre solo debe contener letras.")
        datos_validos = False

    if not seccion.isalnum():
        print("Error: La sección no debe contener símbolos.")
        datos_validos = False

    if not lenguaje.isalpha():
        print("Error: El lenguaje solo debe contener letras.")
        datos_validos = False

    # Verificación contra los datos registrados
    if datos_validos:
        if cedula != CEDULA_REGISTRADA or nombre != NOMBRE_REGISTRADO \
           or seccion != SECCION_REGISTRADA or lenguaje != LENGUAJE_REGISTRADO:
            print("Error: Los datos no coinciden con el usuario registrado.")
            datos_validos = False

    if datos_validos:
        print("\nBienvenido, acceso concedido.")
        print(f"Usuario: {nombre} | Cédula: {cedula}")
    else:
        print("\nAcceso denegado.")

    print("--- FIN DEL SISTEMA ---\n")
    return datos_validos  # Devuelve True si los datos son correctos


# ==============================
# CONVERSOR DE TEMPERATURA
# ==============================
def conversor_temperatura(fahrenheit):
    return (fahrenheit - 32) * 5 / 9


def ejecutar_conversion_temperatura():
    print("--- CONVERSOR DE TEMPERATURA ---")
    try:
        grados_fahrenheit = float(input("Ingrese los grados Fahrenheit: "))
        grados_celsius = conversor_temperatura(grados_fahrenheit)
        print(f"{grados_fahrenheit}°F equivalen a {grados_celsius:.2f}°C\n")
    except ValueError:
        print("Error: Debe ingresar un número válido.\n")


# ==============================
# CLASIFICACIÓN DE ANIMALES
# ==============================
def clasificar_animales(animal):
    herbivoros = ["vaca", "caballo", "conejo", "oveja", "jirafa"]
    carnivoros = ["leon", "tigre", "lobo", "zorro", "leopardo"]
    omnivoros = ["oso", "cerdo", "humano", "perro", "mapache"]

    if animal in herbivoros:
        return "herbívoro"
    elif animal in carnivoros:
        return "carnívoro"
    elif animal in omnivoros:
        return "omnívoro"
    else:
        return "animal no encontrado"


def ejecutar_clasificacion_animales():
    print("--- CLASIFICACIÓN DE ANIMALES ---")
    print("Animales disponibles: vaca, caballo, conejo, oveja, jirafa, "
          "leon, tigre, lobo, zorro, leopardo, oso, cerdo, humano, perro, mapache")
    animal = input("Ingrese el animal a clasificar: ").lower()
    resultado = clasificar_animales(animal)
    print(f"El animal seleccionado es {animal} y su clasificación es {resultado}\n")


# ==============================
# LETRAS PARES E IMPARES
# ==============================
def letras_pares_impares():
    palabra = input("Ingrese una palabra: ").lower()
    letras_pares = ""
    letras_impares = ""

    for i in range(len(palabra)):
        if i % 2 == 0:
            letras_pares += palabra[i]
        else:
            letras_impares += palabra[i]

    print(f"Letras en posiciones pares: {letras_pares}")
    print(f"Letras en posiciones impares: {letras_impares}\n")


# ==============================
# NÚMEROS PRIMOS
# ==============================
def es_primo(numero):
    if numero < 2:
        return False
    for i in range(2, int(numero ** 0.5) + 1):
        if numero % i == 0:
            return False
    return True


def verificar_numero_primo():
    try:
        numero = int(input("Ingrese un número: "))
        if es_primo(numero):
            print("El número es primo.\n")
        else:
            print("El número NO es primo.\n")
    except ValueError:
        print("Error: Debe ingresar un número entero.\n")


# ==============================
# CUADRADO CON DIAGONAL
# ==============================
def mostrar_cuadrado_con_diagonal():
    try:
        tamaño_cuadrado = int(input("Ingrese el tamaño del cuadrado: "))
        for fila in range(tamaño_cuadrado):
            linea = ""
            for columna in range(tamaño_cuadrado):
                if fila == columna:
                    linea += "X"
                else:
                    linea += "*"
            print(linea)
        print()
    except ValueError:
        print("Error: Debe ingresar un número entero.\n")


# ==============================
# CREAR PERSONA Y ANIMAL
# ==============================
def crear_persona():
    persona = {}
    persona["nombre"] = input("Ingrese el nombre de la persona: ")
    persona["edad"] = input("Ingrese la edad: ")
    return persona


def mostrar_persona(persona):
    print("\nDatos de la persona:")
    for clave, valor in persona.items():
        print(f"{clave}: {valor}")
    print()


def crear_animal():
    animal = {}
    animal["nombre"] = input("Ingrese el nombre del animal: ")
    animal["clasificacion"] = input("Ingrese la clasificación del animal (por ejemplo, carnivoro): ")
    return animal


def mostrar_animal(animal):
    print("\nDatos del animal:")
    for clave, valor in animal.items():
        print(f"{clave}: {valor}")
    print()


# ==============================
# MAIN
# ==============================
def main():
    # Validamos acceso antes de continuar
    acceso = sistema_ingreso()
    if not acceso:
        print("No puede continuar. Fin del programa.")
        return  # termina la ejecución si los datos no son correctos

    # Si el acceso es correcto, se ejecutan todas las funciones
    ejecutar_conversion_temperatura()
    ejecutar_clasificacion_animales()
    letras_pares_impares()
    verificar_numero_primo()
    mostrar_cuadrado_con_diagonal()

    persona = crear_persona()
    mostrar_persona(persona)

    animal = crear_animal()
    mostrar_animal(animal)


if __name__ == "__main__":
    main()