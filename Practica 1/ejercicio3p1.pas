{Realizar un programa que permita crear un archivo de texto. El archivo se debe
cargar con la información ingresada mediante teclado. La información a cargar
representa los tipos de dinosaurios que habitaron en Sudamérica. La carga finaliza
al procesar el nombre ‘zzz’ que no debe incorporarse al archivo.
}

program ejercicio3p1;
type
    dinosaurio = record
        nombre: String[15];
        tipo: String[15];
    end;
var
    arch : text;
    dino : dinosaurio;
begin
    assign(arch,'dinosaurios.txt');
    rewrite(arch);
    writeln('Ingrese el nombre de un dinosaurio(zzz para finalizar)');
    readln(dino.nombre);

    while (dino.nombre <> 'zzz') do begin
        writeln('Ingrese el tipo del dinosaurio');
        readln(dino.tipo);
        write(arch,dino.nombre);
        write(arch,'',dino.tipo);
        writeln(); // para saltar de linea por cada dinosaurio
        writeln('Ingrese el nombre del dinosaurio(zzz para finalizar)');
        readln(dino.nombre);
    end;
    
    close(arch);
end.