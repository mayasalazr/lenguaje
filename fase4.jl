function calcular_promedio(notas)
    return sum(notas) / length(notas)
end

# Estructura de datos:
# Curso => lista de estudiantes
# Cada estudiante es un diccionario
cursos = Dict(
    "Matemáticas" => [
        Dict("nombre" => "Ana", "notas" => [80, 90, 85]),
        Dict("nombre" => "Luis", "notas" => [60, 70, 65])
    ],
    "Programación" => [
        Dict("nombre" => "Carlos", "notas" => [100, 95, 98]),
        Dict("nombre" => "Marta", "notas" => [75, 80, 78])
    ]
)

println("Sistema de cursos: ")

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
            println("  Estado: Aprobado\n")
        else
            println("  Estado: Reprobado\n")
        end
    end

    
    promedio_curso = suma_promedios / length(estudiantes)
    println("Promedio del curso ", curso, ": ", promedio_curso)
end