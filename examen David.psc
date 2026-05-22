// Subproceso para pillar si el dato quedó bien metido (solo 1 o 0)
SubProceso esta <- validar_asistencia(dato)
	Definir esta Como Logico
	
	Si dato == 1 O dato == 0 Entonces
		esta <- Verdadero
	Sino
		esta <- Falso
	FinSi
FinSubProceso

// Proceso principal
Algoritmo ControlAsistencia
	//usamos el marca literalmente para marcar si vino o no vino para qquede marcado por eso ese marca
	Definir total_estudiantes, i, marca, vino, falto Como Entero
	// Inicializamos los contadores en 0 para que arranquen limpios antes de pasar asistencia
	vino <- 0
	falto <- 0
	Escribir "¿Cuantos estudiates va a revisar hoy, trainer?"
	Leer total_estudiantes
	
	// Ciclo para pasar la lista uno por uno
	Para i <- 1 Hasta total_estudiantes Con Paso 1 Hacer
		Escribir "---------------------------------------------"
		Escribir "Estudiante numero ", i, ":"
		Escribir "¿Llego o no llego? (1 = Si vino, 0 = No vino / Falto):"
		Leer marca
		
		//validacion para numersdiferentes a 1 o 0
		Mientras NO validar_asistencia(marca) Hacer
			Escribir "Ese numero no cuadra. Coloque 1 (si vino) o 0 (si falti):"
			Leer marca
		FinMientras
		
		// Sumamos al grupo que corresponde
		Si marca == 1 Entonces
			vino <- vino + 1
		Sino
			falto <- falto + 1
		FinSi
	FinPara
	
	// Reporte final con los q viniero y los q no vinieron
	Escribir "======================================================"
	Escribir "                   REPORTE FINAL                      "
	Escribir "======================================================"
	Escribir "Total gente revisada: ", total_estudiantes
	Escribir "Los que si llegaron:  ", vino
	Escribir "Los que no vinieron:  ", falto
	Escribir "======================================================"
FinAlgoritmo