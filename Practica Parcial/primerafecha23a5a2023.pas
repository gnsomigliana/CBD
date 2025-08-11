{
Se desea manejar un archivo con informaci´on de profesionales de una cl´ınica. Se sabe que el archivo utiliza la t´ecnica
de lista invertida para aprovechamiento de espacio. Es decir las bajas se realizan apilando registros borrados y las
altas reutilizando registros borrados. El registro en la posici´on 0 del archivo se usa como cabecera de la pila de
registros borrados.

Type
profesional = Record
DNI: integer;
nombre: String;
apellido: String;
end;
tArchivo = File of profesional;
Nota: El valor 0 en el campo DNI significa que no existen registros borrados, y - N indica que el pr´oximo registro
a reutilizar es el N, siendo ´este un n´umero relativo de registro v´alido.

Se solicita implementar los siguientes m´odulos:

(Crear el Archivo Maestro con un archivo de texto que se recibe como par´ametro. Asumir que en el programa
principal s´olo est´a hecho el assign de los archivos. Tenga en cuenta la restricci´on de lectura de los campos en los
archivos de texto)

Procedure crear(var arch: tArchivo; var info: TEXT);

(Abre el archivo y agrega una persona. La persona se recibe como par´ametro y debe utilizar la pol´ıtica descripta
anteriormente para recuperaci´on de espacio)

Procedure agregar(var arch: tArchivo; p: profesional);

(Abre el archivo y elimina la persona que tiene el DNI que se recibe como par´ametro manteniendo la pol´ıtica
descripta anteriormente. La persona puede no existir. Si existe se agrega al archivo de bajas. Tenga en cuenta la
restricci´on de lectura de los campos en los archivos de texto)

Procedure eliminar(var arch: tArchivo; DNI: integer; var bajas: TEXT);

}


program primerafecha23a5a2023;
Type
    profesional = Record
        DNI: integer;
        nombre: String;
        apellido: String;
end;
tArchivo = File of profesional;

Procedure eliminar(var arch: tArchivo; DNI: integer; var bajas: TEXT);
var
    posLibreCab, posLibre: integer;
    reg,regAux: profesional;
begin
    Rewrite(bajas);
    Reset(arch);
    Read(arch,reg);
    posLibreCab:= reg.DNI; //guardamos posicion del proximo registro libre de la cabecera, si es 0 no hay registros libres
    reg.DNI := 88888888; //ponemos en un numero random para entrar al bucle
    while (not Eof(arch)) do begin
        while (reg.DNI <> DNI) do
            Read(arch,reg);
        if(reg.DNI = DNI) then begin
            //Agrego a archivo de bajas
            Write(bajas, reg.DNI,reg.nombre,reg.apellido);
            WriteLn();
            
            //hago baja con reutilizacion de espacio
            posLibre:= FilePos(arch) -1;
            reg.DNI := posLibreCab;
            Seek(arch, posLibre);
            Write(arch,reg); //paso el valor de cabecera al registro

            reg.DNI:= posLibre;
            Seek(arch,0);
            Write(arch,reg); //actualizo cabecera
        end;
    end;

end;


Procedure agregar(var arch: tArchivo; p: profesional);
var
    posLibre : integer;
    reg: profesional;
begin
    Reset(arch);
    Read(arch,reg);
    posLibre:= reg.DNI;
    if (posLibre = 0)then begin
        Seek(arch,FileSize(arch));
        Write(arch,p);
    end
    else begin
        Seek(arch,posLibre);
        Read(arch,reg);
        Seek(arch,0);
        Write(arch,reg);// copiamos el contenido del registro libre (a utilizar) en la cabecera ya que este contiene el proximo registro libre (0 si no hay)
        
        Seek(arch,posLibre);
        Write(arch,p); //agregamos el registro en el lugar libre
    end;
    Close(arch);
end;

Procedure crear(var arch: tArchivo; var info: TEXT);
var
    reg: profesional;
begin
    Reset(info);
    Rewrite(arch);
    reg.DNI := 0;
    write(arch,reg); //inicializamos cabecera (0 para indicar que no hay proximo registro libre)
    while (not Eof(info)) do begin
        Readln(info,reg.DNI,reg.nombre,reg.apellido);
        Write(arch,reg);
    end;
    Close(info);
    Close(arch);
end;




var
    archivoOr,archivoBajas: text;
    archivoMae: tArchivo;
    dniBorrar: integer;
begin
    Assign(archivoOr,'archivo.txt');
    Assign(archivoaMae,'archivoBin.bin');
    p:= null;
    crear(archivoMae,archivoOr);
    agregar(archivoMae,p);
    Readln(dniBorrar);
    eliminar(archivoMae,dniBorrar,archivoBajas);

end.