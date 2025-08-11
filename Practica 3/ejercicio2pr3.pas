{ Se dispone de un archivo que contiene información de autos en alquiler de una rentadora. Se
sabe que el archivo utiliza la técnica de lista invertida para aprovechamiento de espacio. Es
decir las bajas se realizan apilando registros borrados y las altas reutilizando registros
borrados. El registro en la posición 0 del archivo se usa como cabecera de la pila de registros
borrados.

Type
tVehiculo= Record
codigoVehiculo:integer;
patente: String;
#motor:String;
cantidadPuertas: integer;
precio:real;
descripcion:String
end;

tArchivo = File of tVehiculo;

Nota: El valor ‘0’ en el campo descripción significa que no existen registros borrados, y ‘N’
indica que el próximo registro a reutilizar es el N, siendo éste un número relativo de registro
válido.

Se solicita implementar los siguientes módulos:
Abre el archivo y agrega un vehículo para alquiler, el mismo se recibe como parámetro y
debe utilizar la política descripta anteriormente para recuperación de espacio

Procedure agregar (var arch: tArchivo; vehiculo: tVehiculo);
var
Begin
End;
Abre el archivo y elimina el vehículo que posea el código recibido como parámetro
manteniendo la política descripta anteriormente
Procedure eliminar (var arch: tArchivo; codigoVehiculo: integer);
var
Begin
End;}

program ejercicio2pr3;
const 
    NO_BORRADOS = 0;
type
    tVehiculo= Record
        codigoVehiculo:integer;
        patente: String;
        motor:String;
        cantidadPuertas: integer;
        precio:real;
        descripcion:String
    end;

tArchivo = File of tVehiculo;

//SE UTILIZA LA DESCRIPCION PARA ALMACENAR EL PROXIMO REGISTRO LIBRE, 0 EN CASO DE QUE NO HAYA PROXIMO LIBRE

Procedure agregar (var arch: tArchivo; vehiculo: tVehiculo); 
var
    slibre: String;
    nlibre: integer;
    codError: integer; //la funcion Val requiere un tercer parametro por si sucede algun error
Begin
    Reset(tArchivo);
    Read(tArchivo, slibre);
    Val(slibre,nlibre,codError);
    if (nlibre = NO_BORRADOS) then begin // no hay registros borrados por lo que inserto 
        Seek(tArchivo,FileSize(tArchivo));
        Write(tArchivo,vehiculo);
    end
    else begin //hay registros borrados apilados
        Seek(tArchivo,nlibre);
        Read(tArchivo,slibre);// leo contenido de nlibre que va a ser el NRR del proximo registro libre (sino sera 0)
        Seek(tArchivo,0);
        Write(tArchivo,slibre); //actualizo cabecera
        Seek(tArchivo,nlibre);
        Write(tArchivo,vehiculo);
    end;
    Close(tArchivo);
End;

Procedure eliminar (var arch: tArchivo; codigoVehiculo: integer);
var
    slibre: String;
    nlibre: integer;
    regAct: tVehiculo;
Begin
    regAct.codigoVehiculo = 999999999;
    Reset(tArchivo);
    Read(tArchivo,slibre);
    
    while (not (Eof(tArchivo) or regAct.codigoVehiculo = codigoVehiculo)) do
        Read(tArchivo,regAct);
    if (regAct.codigoVehiculo = codigoVehiculo) then begin 
        nlibre = FilePos(tArchivo) - 1; //guardo el NRR del lugar del vehiculo a borrar, que pasara a ser espacio libre
        Seek(tArchivo,nlibre); 
        Write(tArchivo,slibre); //le paso el valor de la cabecera al lugar del vehiculo a borrar, "enlazando" los registros libres
        Str(nlibre,slibre); //convierto el lugar libre en string para actualizar la cabecera y enlazar los registros libres
        Seek(tArchivo,0);
        Write(tArchivo,slibre);
    end
    else begin
        WriteLn('No se encontro el vehiculo a borrar en el archivo');
    end;

    Close(tArchivo);
End;

var
    archivo : tArchivo;
    vehiculoAgregar: tVehiculo;
    codBorrar: integer;
    nombreArchivo : String;

begin
    WriteLn('Ingrese el nombre del archivo:');
    ReadLn(nombreArchivo);
    Assign(archivo,nombreArchivo);
    WriteLn('Ingrese codigo de vehiculo a borrar');
    ReadLn(codBorrar);
    eliminar(archivo,codBorrar);
    WriteLn('Ingrese datos del vehiculo a agregar:');
    //Supongo que se ingresan todos los archivos
    vehiculoAgregar := null; //lo pongo en null pero en realidad tendria que crear el registro con los datos ingresados por el usuario (falta de tiempo)
    agregar(archivo,vehiculoAgregar);
end.