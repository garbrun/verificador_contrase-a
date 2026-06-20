Algoritmo VerificadorContrasena
	// ----- Declaracion de variables -----
	Definir clave, letrasMay, numeros, especiales, car Como Cadena
	Definir largo, conteo, i, j Como Entero
	Definir tiene_mayuscula, tiene_numero, tiene_especial Como Lógico
	// ----- Catalogos de referencia -----
	letrasMay <- 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
	numeros <- '0123456789'
	especiales <- '!@#$%^&*()_-+=<>?/{}[]'
	// ----- Banderas inician en Falso -----
	tiene_mayuscula <- Falso
	tiene_numero <- Falso
	tiene_especial <- Falso
	// ----- Entrada -----
	Escribir 'Ingresa la clave a verificar: '
	Leer clave
	largo <- Longitud(clave)
	// ----- Recorrer la clave caracter por caracter -----
	// (equivale al  for caracter in clave  de Python)
	Para i<-1 Hasta largo Con Paso 1 Hacer
		car <- Subcadena(clave,i,i)
		// Verifico si es mayuscula  ->  equivale a  "car in letrasMay"
		// PSeInt no tiene "in", asi que comparo car contra cada letra del catalogo
		Para j<-1 Hasta Longitud(letrasMay) Con Paso 1 Hacer
			Si car=Subcadena(letrasMay,j,j) Entonces
				tiene_mayuscula <- Verdadero
			FinSi
		FinPara
		// Verifico si es numero
		Para j<-1 Hasta Longitud(numeros) Con Paso 1 Hacer
			Si car=Subcadena(numeros,j,j) Entonces
				tiene_numero <- Verdadero
			FinSi
		FinPara
		// Verifico si es caracter especial
		Para j<-1 Hasta Longitud(especiales) Con Paso 1 Hacer
			Si car=Subcadena(especiales,j,j) Entonces
				tiene_especial <- Verdadero
			FinSi
		FinPara
	FinPara
	// ----- Contar cuantas condiciones se cumplen -----
	conteo <- 0
	Si tiene_mayuscula Entonces
		conteo <- conteo+1
	FinSi
	Si tiene_numero Entonces
		conteo <- conteo+1
	FinSi
	Si tiene_especial Entonces
		conteo <- conteo+1
	FinSi
	// ----- Evaluar segun largo y conteo -----
	Si largo>=16 Entonces
		Si conteo=3 Entonces
			Escribir 'Tu contraseña es muy segura'
		SiNo
			Si conteo=2 Entonces
				Escribir 'Tu contraseña es segura'
			SiNo
				Si conteo=1 Entonces
					Escribir 'Tu clave es aceptable'
				SiNo
					Escribir 'Tu contraseña es débil'
				FinSi
			FinSi
		FinSi
	SiNo
		Si largo>=12 Y largo<16 Entonces
			Si conteo=3 Entonces
				Escribir 'Tu contraseña es muy segura'
			SiNo
				Si conteo=2 Entonces
					Escribir 'Tu contraseña es segura'
				SiNo
					Si conteo=1 Entonces
						Escribir 'Tu clave es aceptable'
					SiNo
						Escribir 'Tu contraseña es débil'
					FinSi
				FinSi
			FinSi
		SiNo
			Si largo>=8 Y largo<12 Entonces
				Si conteo=3 Entonces
					Escribir 'Tu contraseña es muy segura'
				SiNo
					Si conteo=2 Entonces
						Escribir 'Tu contraseña es segura'
					SiNo
						Si conteo=1 Entonces
							Escribir 'Tu clave es aceptable'
						SiNo
							Escribir 'Tu contraseña es débil'
						FinSi
					FinSi
				FinSi
			SiNo
				Si largo>=4 Y largo<8 Entonces
					Si conteo=3 Entonces
						Escribir 'Tu contraseña es muy segura'
					SiNo
						Si conteo=2 Entonces
							Escribir 'Tu contraseña es segura'
						SiNo
							Si conteo=1 Entonces
								Escribir 'Tu clave es aceptable'
							SiNo
								Escribir 'Tu contraseña es débil'
							FinSi
						FinSi
					FinSi
				SiNo
					Escribir 'Tu clave es muy débil'
				FinSi
			FinSi
		FinSi
	FinSi
FinAlgoritmo
