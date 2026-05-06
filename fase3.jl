#Funcion para calcular promedio
function calcular_promedio(lista)
    return sum(lista) / length(lista)
end

#Funcion para encontrar el mayor 
function encontra_mayor(lista)
    mayor = lista[1]
    for snum in lista
        if num > mayor
            mayor = num 
        end 
    end
    return mayor
end 

#Funcion para encontrar el menor
function encontrar_menor(lista)
    menor = lista[1]
    for snum in lista
        if num < menor
            menor = num 
        end 
    end
    return menor
end 

#Programa principal
println("Ingrese sus números separados por espacios:")
entrada = readline()

numero = parse.(Int, split(entrada))

promedio = calcular_promedio(numeros)
mayor = encontra_mayor(numeros)
menor = encontrar_menor(numeros)

println("REsultados:")
println("Lista:", numeros)
println("Promedio:", promedio)
println("Numero mayor:", mayor)
println("Numero menor:", menor)


