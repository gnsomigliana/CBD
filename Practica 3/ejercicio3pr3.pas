{Una tienda de indumentaria desea almacenar sus productos en un archivo de datos para la
posterior actualización de stock con las compras y ventas de indumentario. Para ello cuenta
con un archivo de texto donde tiene almacenada la siguiente información: código de producto,
nombre, descripción y stock.
a. Deberá realizar un procedimiento que tomando como entrada el archivo de texto,
genere el correspondiente archivo binario de datos.
b. Se reciben por pantalla códigos de indumentaria obsoletos, los cuales deben
eliminarse del archivo de datos, utilizando una marca de borrado. La marca de
borrado consiste en poner valor negativo al stock. Realice el procedimiento
correspondiente
c. A continuación, se solicita realizar un procedimiento que permita realizar el alta de
una nueva indumentaria con los valores obtenidos por teclado.
d. Realice un nuevo procedimiento de baja, suponiendo que la creación del archivo
supuso la utilización de la técnica de lista invertida para reutilización de espacio
(dejó un registro obsoleto al comienzo del archivo como cabecera de lista).
e. Re implemente c, sabiendo que se utiliza la técnica de lista en invertida.
f. Re implementa a, para poder utilizar la técnica de lista invertida.
g. Enumere ventajas que encuentra entre agregar y eliminar indumentaria con o sin
utilización de la técnica de recuperación de espacio libre

Rta:
Creo que la tecnica de lista invertida es mucho mas eficiente en su labor por la capacidad de reutilizar el espacio
ademas su implementacion trae un poco de dificultad al codigo pero es hasta practicarlo y dominarlo. Con solo dos lineas en el archivo de generar
archivo binario podemos empezar a utilizarla(dejar el primer registro osea la cabecera con el campo indicado en -1)

}


program ejercicio3pr3;
const MARCA = -1;
type
    cadena = string[25];
    registroProducto = record
        cod: integer;
        nombre: cadena;
        descripcion: cadena;
        stock: integer;
    end;
    archivo = file of registroProducto;

procedure generarArchivoBinarioListaInvertida(var archivoOr: text; var archivoBin: archivo);
var 
    reg: registroProducto;
begin
    reset(archivoOr);
    Rewrite(archivoBin);
    reg.descripcion := '-1';
    Write(archivoBin,reg);
    while (not Eof(archivoOr)) do begin
        ReadLn(archivoOr,reg.cod,reg.nombre,reg.descripcion,reg.stock);
        Write(archivoBin, reg);
    end;
    Close(archivoOr);
    Close(archivoBin);
end;

procedure altaListaInvertida(var archivoBin: archivo);
var
    reg,regAux: registroProducto;
    posLibreNum,error: integer;
    posLibreString: cadena;

begin
    WriteLn('Ingrese el codigo del producto:');
    ReadLn(reg.cod);
    WriteLn('Ingrese el nombre del producto:');
    ReadLn(reg.nombre);
    WriteLn('Ingrese la descripcion del producto:');
    ReadLn(reg.descripcion);
    WriteLn('Ingrese el stock del producto:');   
    Readln(reg.stock);
    
    Reset(archivoBin);
    Read(archivoBin, regAux);
    posLibreString:= regAux.descripcion; //posicion del proximo registro libre en la cabecera , -1 si no hay 
    Val(posLibreString,posLibreNum,error); //transformamos posicion libre de cabecera a integer

    if(posLibreNum = -1) then begin // no hay bloque libre, inserto al final del archivo
        Seek(archivoBinario,FileSize(archivoBin));
        Write(archivoBin,reg);
    end
    else begin //hay registros libres

        Seek(archivoBin,posLibreNum); //me posiciono en el proximo registro libre de la cabecera
        Read(archivoBin,regAux); //recupero registro con proximo registro libre en regAux
        Seek(archivoBin,0); //me posiciono en la cabecera
        Write(archivoBin,regAux); // copio el proximo registro libre en la cabecera

        Seek(archivoBin, posLibreNum); //vuelvo a la posicion del registro libre de la cabecera
        Write(archivoBin,reg); //escribo registro a añadir
    end;
    Close(archivoBin);
  
end;

{d. Realice un nuevo procedimiento de baja, suponiendo que la creación del archivo
supuso la utilización de la técnica de lista invertida para reutilización de espacio
(dejó un registro obsoleto al comienzo del archivo como cabecera de lista).}

//asumo que la descripcion es el campo elegido para almacenar la posicion del proximo registro libre, -1 si no hay proximo
procedure bajaListaInvertida(var archivoBinario: archivo; codBorrar: integer);
var
    reg: registroProducto;
    posLibre, posNum: integer;
    posString: cadena;

begin
    Reset(archivoBinario);
    Read(archivoBinario,reg);
    posString:= reg.descripcion; //proximo registro libre de cabecera en string

    reg.cod := 999999;
    while (not Eof(archivoBinario)) do begin
        while (reg.cod <> codBorrar) do
            Read(archivoBinario,reg);
        if (reg.cod = codBorrar) then begin
            posLibre:= FilePos(archivoBinario) -1; //obtengo posicion en integer de la coincidencia
            reg.descripcion := posString; //Actualizo el registro con la cabecera
            Seek(archivoBinario,posLibre); //Me posiciono en registro a borrar
            Write(archivoBinario,reg); //Sobreescribo en el archivp

            Str(posLibre,posString); //convierto posicion del proximo registro libre
            Seek(archivoBinario,0); 
            reg.descripcion := posString;
            Write(archivoBinario,reg); //lo guardo en la cabecera
        end;  
    end;
    Close(archivoBinario);
    
end;


procedure altaIndumentaria(var archivoBin: archivo);
var
    reg:registroProducto;
begin
    WriteLn('Ingrese el codigo del producto:');
    ReadLn(reg.cod);
    WriteLn('Ingrese el nombre del producto:');
    ReadLn(reg.nombre);
    WriteLn('Ingrese la descripcion del producto:');
    ReadLn(reg.descripcion);
    WriteLn('Ingrese el stock del producto:');   
    Readln(reg.stock);

    Reset(archivoBin);
    Seek(archivoBin,FileSize(archivoBin));
    Write(archivoBin,reg);
    Close(archivoBin);
end;



procedure generarArchivoBinario(var archivoOr: text; var archivoBin: archivo);
var 
    reg: registroProducto;
begin
    reset(archivoOr);
    Rewrite(archivoBin);
    while (not Eof(archivoOr)) do begin
        ReadLn(archivoOr,reg.cod,reg.nombre,reg.descripcion,reg.stock);
        Write(archivoBin, reg);
    end;
    Close(archivoOr);
    Close(archivoBin);
end;


procedure bajaLogica(var archivoBin: archivo; cod: integer);
var
    reg: registroProducto;
begin
    Reset(archivoBin);
    reg.cod = -8888888;
    while (not Eof(archivoBin)) do begin
        while (reg.cod <> cod) do 
            Read(archivoBin,reg);
        if(reg.cod = cod) then begin
            reg.stock := MARCA;
            Seek(archivoBin, FilePos(archivoBin) -1);
            Write(archivoBin,reg); 
        end;
    end;
    Close(archivoBin);
end;



var
    archivoBinario: archivo;
    archivoOriginal: text;
    nombreBinario,nombreTexto: cadena;

begin
    WriteLn('Ingrese nombre del archivo de texto');
    ReadLn(nombreTexto);
    WriteLn('Ingrese nombre del archivo binario');
    Readln(nombreBinario);
    Assign(archivoOriginal,nombreTexto);
    Assign(archivoBinario,nombreBinario);
    generarArchivoBinario(archivoOriginal,archivoBinario);
    altaIndumentaria(archivoBinario);

end.