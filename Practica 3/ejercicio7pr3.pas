{ Se dispone de un archivo que contiene información de empleados de la facultad. Se sabe que el
archivo utiliza la técnica de lista invertida para aprovechamiento de espacio. Es decir las bajas se
realizan apilando registros borrados y las altas reutilizando registros borrados. El registro en la
posición 0 del archivo se usa como cabecera de la pila de registros borrados.
Type
persona= Record
DNI:integer;
nombre: String;
apellido:String;
sueldo: real;
end;
tArchivo = File of persona;
Nota: El valor 0 en el campo DNI significa que no existen registros borrados, y -N indica que el
próximo registro a reutilizar es el N, siendo éste un número relativo de registro válido.

Se solicita implementar los siguientes módulos:

Crear el Archivo Maestro con un archivo de texto que se recibe como parámetro. Asumir que en el
programa principal sólo está hecho el assign de los archivos. Tenga en cuenta la restricción de
lectura de los campos en los archivos de texto
Procedure crear(var arch: tArchivo; var info:TEXT);

Abre el archivo y agrega una persona. La persona se recibe como parámetro y debe utilizar la
política descripta anteriormente para recuperación de espacio
Procedure agregar (var arch: tArchivo; p: persona);


Abre el archivo y elimina la persona que tiene el DNI que se recibe como parámetro manteniendo
la política descripta anteriormente. La persona puede no existir
Procedure eliminar (var arch: tArchivo; DNI: integer);
}

program ejercicio7pr3;
const
    NO_BORRADOS = 0;
type
    persona= Record
        DNI:integer;
        nombre: String;
        apellido:String;
        sueldo: real;
end;
tArchivo = File of persona;

Procedure crear(var arch: tArchivo; var info:TEXT);
var
    regActual: persona;
begin
    Reset(arch);
    Reset(info);
    Read(arch,regActual); //me salteo la cabecera
    while (not Eof(arch)) do begin
      Read(arch,regActual);
      Write(info, regActual.DNI);
      Write(info, regActual.nombre);
      Write(info, regActual.apellido);
      Write(info, regActual.sueldo);
      WriteLn();    
    end;
end;

//se utiliza el campo DNI para administrar el espacio libre y las ubicaciones del proximo registro libre, en el caso de no haber registros libres se utiliza el 0

Procedure agregar (var arch: tArchivo; p: persona);
var
    nlibre,auxlibre: integer;
    regActual : tArchivo;
begin
    Reset(arch);
    Read(arch, regActual);
    nlibre = regActual.DNI;
    if (nlibre = NO_BORRADOS) then begin //no hay registros libres, inserto a lo ultimo
        Seek(arch, FileSize(arch));
        Write(arch, p);
    end
    else begin //hay registros libres
        Seek(arch,nlibre);
        Read(arch,regActual);
        auxlibre := regActual.DNI;
        Seek(arch,0);
        Write(arch,auxlibre); //actualizo cabecera con el proximo registro libre
    end;
    Seek(arch,nlibre);
    Write(arch,p);
end;

Procedure eliminar (var arch: tArchivo; DNI: integer);
var
    nlibre, auxlibre: Integer;
    regActual, regAux : persona;
begin
    Reset(arch);
    Read(arch, regAux);
    auxlibre := regAux.DNI;
    regActual.DNI := 99999;
    while (not (Eof(arch) or regActual.DNI = DNI) ) do 
        Read(arch,regActual);
    if (regActual.DNI = DNI) then begin
        nlibre = FilePos(arch) - 1;
        Seek(arch, nlibre);
        Write(arch,auxlibre); // le paso el proximo registro libre de la cabecera al registro borrado "enlazandolos"
        Seek(arch,0);
        Write(arch,nlibre); //actualizo la cabecera
    end
    else begin
        WriteLn('No se encontro el DNI de la persona a borrar del archivo');
    end;
end;


var
    arch : tArchivo;
    archivoTexto : Text;
    nombreArchivo, nombreTexto : String;
    DNIborrar : integer;
    personaAgregar : persona;
begin
    WriteLn('Ingrese el nombre del archivo de personas');
    ReadLn(nombreArchivo);
    WriteLn('Ingrese el nombre del archivo maestro de texto');
    ReadLn(nombreTexto);
    Assign(info, nombreTexto);
    Assign(arch, nombreArchivo);
    WriteLn('Ingrese el DNI de la persona a borrar del archivo');
    ReadLn(DNIborrar);
    eliminar(arch,DNIborrar);
    WriteLn('Ingrese los datos de la persona a agregar en el archivo');
    //asumo que se ingresan los datos de la persona
    personaAgregar := null;
    agregar(arch,personaAgregar);
    crear(arch,archivoTexto);
    Close(arch);
    Close(archivoTexto);
end.