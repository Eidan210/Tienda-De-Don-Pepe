Funcion result <- suma(product1)
	definir result Como entero;
	product1 <- num+product1;
FinFuncion

Funcion result <- venta(product1)
	definir result Como entero;
	result <- num-product1;
FinFuncion

Proceso tienda_de_don_pepe
	definir numA, numV, result, caso, opcion, stock Como Entero;
	stock <-50;
	numA<-1;
	
	
	repetir 
		escribir "Bienvenido a: ====Bienvenido a la tienda de don pepe====";
		escribir " ";
		escribir "1. stock actual del agua";
		escribir "2. Registrar Entrada";
		escribir "3. Registar salida";
		escribir "0. salir";
		leer caso;
		segun caso Hacer 
			caso 1: 
				escribir "el stock de agua actual es:", stock;
				si stock <= 5 Entonces
					escribir "Alerta Stock Critico (no se puede retirar si el stock queda negativo)";
				FinSi
			caso 2:
				Escribir "cuanto desea abastecer inventario";
				leer numA;
				si numA > 0 entonces 
					stock <- stock+numA;
					Escribir "Se Realizo el abastecimiento";
				SiNo
					Escribir "numero invalido";
				FinSi
				
			caso 3:
				
				Escribir "cuanta venta de inventario Desea realizar";
				leer numV;
				si stock-numV > 0 Entonces
					stock <- stock-numV;
					Escribir "La cantidad dada se ha vendido";
				FinSi
				
				
				si stock <= 5 Entonces
					escribir "Alerta Stock Critico";
					
					si stock <= 0 Entonces
						
						Escribir "Cantidad Erronea, debe estar en la cantidad disponible";
					FinSi
				FinSi
				
		FinSegun
	hasta que caso == 0
	Escribir "saliendo...";
FinProceso

