Algoritmo ColegioSansebastian
	
		
		Dimension cod[10]
		Dimension nombre[10]
		Dimension p1[10]
		Dimension p2[10]
		Dimension p3[10]
		Dimension inasistencias[10]
		Dimension notaFinal[10]
		
		Definir i, opcion, subopcion, cant Como Entero
		Definir buscarCod, nuevoCod Como Cadena
		Definir promedio Como Real
		Definir encontrado Como Logico
		Definir Volver como cadena
		
		//Esta sera el punto de registro de la base de datos
		Para i <- 1 Hasta 10 Hacer
			cod[i] <- ""
			nombre[i] <- ""
			p1[i] <- 0
			p2[i] <- 0
			p3[i] <- 0
			inasistencias[i] <- 0
			notaFinal[i] <- 0
		FinPara
		
		Repetir
			
			Escribir "========================================"
			Escribir "        SISTEMA ESTUDIANTES      "
			Escribir "       Secundaria San Sebastian   "
			Escribir "========================================"
			Escribir "1. Registrar estudiantes"
			Escribir "2. Asignar / Modificar notas e inasistencias"
			Escribir "3. Modificar datos de un estudiante"
			Escribir "4. Mostrar listado básico"
			Escribir "5. Mostrar listado completo con nota final"
			Escribir "6. Salir"
			Escribir "========================================"
			Escribir "Ingrese una opción: "
			Leer opcion
			
			Segun opcion hacer	
				Caso 1: 
					
					Escribir "¿Como Desea registrar?"
					Escribir "1. Los 10 Estudiantes de una vez"
					Escribir "2. De uno en uno"
					Escribir "Favor solo colora el numero dependiendo de su necesidad"
					Leer subopcion
					
					// Profe quise agregar una opcion para que no pudieran colocar mas de dos caracteres pero me daba problemas al compilar:c
					Si subopcion = 1 Entonces
						Escribir "===Registrando los 10 Estudiantes==="
						Para i <- 1 Hasta 10 Hacer
							Escribir "Estudiante", i,":"
							Escribir "Codigo (ej: 01,02,03): " Sin Saltar
							Leer Cod[i]
							Escribir "nombre" Sin Saltar
							Leer nombre[1]
						FinPara
					SiNo
						Escribir "Cuantos estudiantes desea registrar (1-10): " Sin Saltar
						Leer cant
						si cant >10 Entonces
							cant <- 10
						FinSi
						si cant <1 Entonces
							cant<-1 
						FinSi
						
						Para i<-1 Hasta cant Hacer
							Escribir "Estudiante ", i, ":"
							Escribir "Codigo: " Sin Saltar
							Leer cod[i]
							Escribir "Nombre: " Sin Saltar
							Leer nombre[i]
						FinPara						
					FinSi
				Escribir "¡Registro Completado exitosamente!"
				
			Caso 2:
				
				Escribir "=== ASIGNAR NOTAS E INASISTENCIAS ==="
                Para i <- 1 Hasta 10 Hacer
                    Si nombre[i] <> "" Entonces
                        Escribir "Estudiante ", i, " - ", nombre[i], " (", cod[i], ")"
                        
                        Repetir
                            Escribir "Nota Parcial 1 (0 - 5.0): " Sin Saltar
                            Leer p1[i]
                        Hasta Que p1[i] >= 0 Y p1[i] <= 5.0
                        
                        Repetir
                            Escribir "Nota Parcial 2 (0 - 5.0): " Sin Saltar
                            Leer p2[i]
                        Hasta Que p2[i] >= 0 Y p2[i] <= 5.0
                        
                        Repetir
                            Escribir "Nota Parcial 3 (0 - 5.0): " Sin Saltar
                            Leer p3[i]
                        Hasta Que p3[i] >= 0 Y p3[i] <= 5.0
                    FinSi
                    
                    Escribir "Número de inasistencias: " Sin Saltar
                    Leer inasistencias[i]
                FinPara
                Escribir "¡Notas e inasistencias actualizadas!"
				
			Caso 3:
				
				Escribir "=== MODIFICAR ESTUDIANTE ==="
                Escribir "Ingrese el código del estudiante a modificar: " Sin Saltar
                Leer buscarCod
				
				encontrado<-Falso
				
				Para i<-1 Hasta 10 Hacer
					
					Si cod[i] = buscarCod Entonces
                        Escribir "Estudiante encontrado: ", nombre[i]
                        
                        Escribir "Nuevo nombre (Enter para mantener el actual): " Sin Saltar
                        Leer nuevoCod
                        Si nuevoCod <> "" Entonces
                            nombre[i] <- nuevoCod
							
                        FinSi
						
						Escribir "Nuevo código (Enter para mantener el actual): " Sin Saltar
                        Leer nuevoCod
                        Si nuevoCod <> "" Entonces
                            cod[i] <- nuevoCod
                        FinSi
                        
                        encontrado <- Verdadero
                        Escribir "¡Estudiante modificado correctamente!"
						
					FinSi
					
				FinPara
				
				Si No encontrado Entonces
                    Escribir "No se encontró ningún estudiante con el código ", buscarCod
                FinSi
				
			Caso 4:
				
				Escribir "=== LISTADO BÁSICO DE ESTUDIANTES ==="
                Escribir "COD     NOMBRE"
                Escribir "---------------------"
                Para i <- 1 Hasta 10 Hacer
                    Si nombre[i] <> "" Entonces
                        Escribir cod[i], "     ", nombre[i]
                    FinSi
                FinPara
				
			Caso 5:
				
				Escribir "=== LISTADO COMPLETO CON NOTA FINAL ==="
                Escribir "COD   NOMBRE              P1    P2    P3    INAS    NOTA FINAL"
                Escribir "----------------------------------------------------------------"
				
				Para i<-1 Hasta 10 Hacer
					si nombre[i] <> "" Entonces
						promedio<-(p1[i]) + p2[i] + p3[i] / 3
						
						Si inasistencias[i] >= 15 Entonces
							notaFinal[i] <- promedio - 1
						SiNo si inasistencias[i] >=10 Entonces
								notaFinal[i] <- promedio - 1
							SiNo
								notaFinal[i]<-promedio
							FinSi
							
							Escribir cod[i], "   ", nombre[i], "    ", p1[i], "    ", p2[i], "    ", p3[i], "    ", inasistencias[i], "       ", notaFinal[i]
							
						FinSi
					FinSi
				FinPara
				
			Caso 6:
				Escribir "¡Gracias por usar el sistema!"
				
				Si opcion <> 6 Entonces
					Escribir ""
					Escribir "========================================"
					Escribir "¿Desea volver al menú principal?"
					Escribir "Digite S para Si o N para No" Sin Saltar
					Leer Volver
					
					Si Mayusculas(volver) = "N" Entonces
						
					FinSi
				FinSi
		FinSegun
		
		Hasta Que opcion = 6
    
FinAlgoritmo
