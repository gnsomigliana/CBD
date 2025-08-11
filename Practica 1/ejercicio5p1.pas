{Realizar un programa, con la declaración de tipos correspondientes que permita
crear un archivo de registros no ordenados con información de especies de flores
originarias de América. La información será suministrada mediante teclado. De
cada especie se registra: número de especie, altura máxima, nombre científico,
nombre vulgar, color y altura máxima que alcanza. La carga del archivo debe
finalizar cuando se reciba como nombre científico: ’zzz’.
Además se deberá contar con opciones del programa que posibiliten:
a) Reportar en pantalla la cantidad total de especies y la especie de menor y de
mayor altura a alcanzar.
b) Listar todo el contenido del archivo de a una especie por línea.
c) Modificar el nombre científico de la especie flores cargada como: Victoria
amazonia a: Victoria amazónica.
d) Añadir una o más especies al final del archivo con sus datos obtenidos por
teclado. La carga finaliza al recibir especie “zzz”.
e) Listar todo el contenido del archivo, en un archivo de texto llamado “flores.txt”.
El archivo de texto se tiene que poder reutilizar.
f) ¿Qué cambiaría en la escritura del archivo de texto si no fuera necesario
utilizarlo? Rewrite y write}

program ejercicio5p1;
type 
    flores = record
        numeroEspecie: integer;
        alturaMaxima: real;
        nombreC: String[25];
        nombreV: String[25];
        color: String[25];
    end;
    archivoFlores = file of flores;

procedure leerFlor(var flor: flores);
begin
    WriteLn('Ingrese el nombre cientifico de la flor ("zzz" para finalizar)');
    ReadLn(flor.nombreC);
    if (flor.nombreC <> 'zzz') then begin
        WriteLn('Ingrese el nombre vulgar de la flor');
        ReadLn(flor.nombreV);
        WriteLn('Ingrese el numero de especie de la flor');
        ReadLn(flor.numeroEspecie);      
        WriteLn('Ingrese la altura maxima de la flor');
        ReadLn(flor.alturaMaxima);
        WriteLn('Ingrese el color de la flor');
        ReadLn(flor.color);
    end;
end;

procedure crearArchivoDeFlores(arch: archivoFlores);
var
    flor: flores;
begin
    Rewrite(arch);
    leerFlor(flor);
    while(flor.nombreC <> 'zzz')do begin
      Write(arch,flor);
      leerFlor(flor);
    end;
    Close(arch);
end;

procedure contarCantidades(arch: archivoFlores);
var
    cantMax,cantMin: real;
    cant: integer;
    aux: flores;
begin
    Reset(arch);
    while (not eof(arch)) do begin
        Read(aux);
        if(aux.alturaMaxima > cantMax)then
            cantMax := aux.alturaMaxima;
        if(aux.alturaMaxima < cantMin)then
            cantMin := aux.alturaMaxima;
        cant := cant + 1; //asumo que las especies no vienen repetidas, esta mal?
    end;
    Close(arch);
end;

procedure añadirFlores(arch:archivoFlores);
var
    flor: flores;
begin
    Reset(arch);
    Seek(arch, FileSize(arch));
    leerFlor(flor);
    while (flor.nombreC <> 'zzz') do begin
        Write(arch,flor);
        leerFlor(flor);  
    end;
    Close(arch);
end;

procedure listarContenido(arch: archivoFlores);
var
    aux: flores;
begin
    Reset(arch);
    while (not eof(arch)) do begin
        read(aux);
        Write(aux.nombreC);
        Write(' ', aux.nombreV);
        Write(' ', aux.numeroEspecie);
        Write(' ', aux.alturaMaxima);
        Write(' ', aux.color);
        WriteLn();
    end;
    Close(arch);
end;

procedure crearArchivoDeTexto(arch: archivoFlores ; var texto: text);
var
    aux: flores;
begin
    Reset(arch);
    Reset(texto);
    while (not eof(arch)) do begin
        read(aux);
        Write(texto, aux.nombreC);
        Write(texto,' ', aux.nombreV);
        Write(texto,' ', aux.numeroEspecie);
        Write(texto,' ', aux.alturaMaxima);
        Write(texto,' ', aux.color);
        WriteLn(texto);
    end;
    Close(arch);
    Close(texto);
end;

procedure modificarFlorEspecifica(arch: archivoFlores);
var
    aux: flores;
begin
    Reset(arch);
    while (not eof(arch)) do begin
        read(aux);
        if (aux.nombreC = 'Victoria amazonia') then begin
            aux.nombreC := 'Victoria amazonica';
            Seek(arch, FilePos(arch) - 1); //vuelvo a la posicion donde encontre el archivo buscado
            Write(arch,aux);        
        end; //duda podria hacer un break para salir del bucle una vez que encuentre el registro? porque me cambiaria el eof
    end;
    Close(arch);
end;

var
    arch: archivoFlores;
    archivoTexto:Text;
    nombreArchivoTexto: String[25];
    nombreArchivoFlores: String[25];

begin
    WriteLn('Ingrese el nombre del archivo de flores(binario):');
    ReadLn(nombreArchivoFlores);
    Assign(arch,nombreArchivoFlores);
    crearArchivoDeFlores(arch);
    añadirFlores(arch);
    contarCantidades(arch);
    listarContenido(arch);
    modificarFlorEspecifica(arch);
    WriteLn('Ingrese el nombre del archivo de texto:');
    ReadLn(nombreArchivoTexto);
    Assign(archivoTexto,nombreArchivoTexto);
    crearArchivoDeTexto(arch,archivoTexto);
end.

