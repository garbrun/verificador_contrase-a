clave = input("Ingresa la clave a verificar: ")
longitud = len(clave)

letra_mayuscula = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
numero = "0123456789"
caracter_especial = "!@#$%^&*()_-+=<>?/{}[]"

tiene_letra_mayuscula = False
tiene_numero = False
tiene_caracter_especial = False


for caracter in clave:

    # Primero verifico si tiene letras mayusculas

    if caracter in letra_mayuscula:

        tiene_letra_mayuscula = True

    # Verifico si tiene Numeros

    if caracter in numero:

        tiene_numero = True

    # Verifico si tiene Caracteres especiales

    if caracter in caracter_especial:

        tiene_caracter_especial = True

conteo = tiene_letra_mayuscula + tiene_numero + tiene_caracter_especial

# Verificar la longitud de la clave.

if longitud >= 16:
    if conteo == 3:
        print("Tu contraseña es muy segura")
    elif conteo == 2:
        print("Tu contraseña es segura")
    elif conteo == 1:
        print("Tu Clave es aceptable")
    else:
        print("Tu contraseña es débil")

elif 12 <= longitud < 16:
    if conteo == 3:
        print("Tu contraseña es muy segura")
    elif conteo == 2:
        print("Tu contraseña es segura")
    elif conteo == 1:
        print("Tu Clave es aceptable")
    else:
        print("Tu contraseña es débil")

elif 8 <= longitud < 12:
    if conteo == 3:
        print("Tu contraseña es muy segura")
    elif conteo == 2:
        print("Tu contraseña es segura")
    elif conteo == 1:
        print("Tu Clave es aceptable")
    else:
        print("Tu contraseña es débil")

elif 4 <= longitud < 8:
    if conteo == 3:
        print("Tu contraseña es muy segura")
    elif conteo == 2:
        print("Tu contraseña es segura")
    elif conteo == 1:
        print("Tu Clave es aceptable")
    else:
        print("Tu contraseña es débil")

else:
    print("Tu clave es muy debil")
