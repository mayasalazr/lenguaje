function calcular_promedio(notas)
    return sum(notas) / length(notas)
end

cursos = Dic()

println("¿Cuántos cursos desea ingresar?")
num_cursos = parse(Int, readline())

for i in 1:num_cursos
    println("Ingrese el nombre del curso:")
    nombre_curso = readline()

    estudiantes = []

    println("¿Cuántos estudiantes tiene el curso?")
    num_estudiantes = parse(Int, readline())

    for j in 1:num_estudiantes
        println("\nNombre del estudiante:")
        nombre = readline()

        println("Ingrese las notas separadas por espacio:")
        entrada = readline()
        notas = parse.(Int, split(entrada))

        
        estudiante = Dic(
            "nombre" => nombre,
            "notas" => notas
        )

        push!(estudiantes, estudiante)
    end

    cursos[nombre_curso] = estudiantes
end

println("\nRESULTADOS\n")

Procesar datos
for (curso, estudiantes) in cursos
    println("Curso: ", curso)

    suma_promedios = 0

    for estudiante in estudiantes
        nombre = estudiante["nombre"]
        notas = estudiante["notas"]

        promedio = calcular_promedio(notas)
        suma_promedios += promedio

        println("  Estudiante: ", nombre)
        println("  Notas: ", notas)
        println("  Promedio: ", promedio)

        if promedio >= 70
            println(" Estado: Aprobado\n")
        else
            println(" Estado: Reprobado\n")
        end
    end

    promedio_curso = suma_promedios / length(estudiantes)
    println("Promedio del curso: ", promedio_curso)
end