{Desarrollar un programa que permita la apertura de un archivo de números enteros
no ordenados. La información del archivo corresponde a la cantidad de votantes
de cada ciudad de la Provincia de Buenos Aires en una elección presidencial.
Recorriendo el archivo una única vez, informe por pantalla la cantidad mínima y
máxima de votantes. Además durante el recorrido, el programa deberá listar el
contenido del archivo en pantalla. El nombre del archivo a procesar debe ser
proporcionado por el usuario.}


program ejercicio2p1;
type
    eleccion = record
        votantes: integer;
    end;
    archivoLectura = file of eleccion; //si se declara como file of ya es un archivo binario
var
    nomArch: String;
    arch : archivoLectura; //arch : text declara el archivo como texto
    cantMin, cantMax: integer;
    aux: eleccion;
begin
    cantMin := 9999;
    cantMax := 0;
    writeln('Ingrese el nombre del archivo a leer');
    readln(nomArch);
    assign(arch,nomArch);
    rewrite(arch);

    while (not eof(arch)) do begin
        read(nomArch,aux);
        writeln(aux.votantes);
        if (aux.votantes > cantMax) then
            cantMax:= aux.votantes;
        if (aux.votantes < cantMin) then
            cantMin:= aux.votantes;
    end;
    
    writeln('La cantidad maxima de votantes es: ', cantMax);
    writeln('La cantidad minima de votantes es: ', cantMin);
    close(nomArch);
end.