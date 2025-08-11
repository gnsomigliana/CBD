{Realizar un programa que permita crear un archivo conteniendo información de
nombres de materiales de construcción, el archivo no es ordenado. Efectúe la
declaración de tipos correspondiente y luego realice un programa que permita la
carga del archivo con datos ingresados por el usuario. El nombre del archivo debe
ser proporcionado por el usuario. La carga finaliza al procesar el nombre ‘cemento’
que debe incorporarse al archivo.}

{EN ARCHIVOS BINARIOS NO USAR WRITELN SINO WRITE}

program ejercicio1p1;
type
    materiales = record
        nombre: string;
    end;
    archivo = file of materiales;                  

var
    arch: archivo;
    nomArch: string;
    material : materiales;

begin 
    writeln('Ingrese el nombre del archivo a crear:');
    readln(nomArch);
    assign(arch, nomArch);
    rewrite(arch);
    writeln('Ingrese nombre de un material');
    readln(material.nombre);

    while (material.nombre <> '0') do begin
        write(arch,material.nombre);
        writeln('Ingrese nombre de un material');
        readln(material.nombre);
    end;

    write(arch, material.nombre);
    close(arch);

end.
