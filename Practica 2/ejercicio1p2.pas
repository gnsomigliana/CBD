{El área de recursos humanos de un ministerio administra el personal del mismo
distribuido en 10 direcciones generales.
Entre otras funciones, recibe periódicamente un archivo detalle de cada una de las
direcciones conteniendo información de las licencias solicitadas por el personal.
Cada archivo detalle contiene información que indica: código de empleado, la fecha y
la cantidad de días de licencia solicitadas. El archivo maestro tiene información de
cada empleado: código de empleado, nombre y apellido, fecha de nacimiento,
dirección, cantidad de hijos, teléfono, cantidad de días que le corresponden de
vacaciones en ese periodo. Tanto el maestro como los detalles están ordenados por
código de empleado. Escriba el programa principal con la declaración de tipos
necesaria y realice un proceso que reciba los detalles y actualice el archivo maestro
con la información proveniente de los archivos detalles. Se debe actualizar la cantidad
de días que le restan de vacaciones. Si el empleado tiene menos días de los que
solicita deberá informarse en un archivo de texto indicando: código de empleado,
nombre y apellido, cantidad de días que tiene y cantidad de días que solicita.}

program ejercicio1p2;
const DIRECCIONES = 10; CORTE = 99999999;
type
    empleadoMaestro = record
        codEmpleado : integer;
        nombre : String[25];
        apellido : String[25];
        fechaNacimiento : String[10]; //asumo que es en formato dd/mm/aaaa
        direccion : String[25];
        cantHijos : integer;
        telefono : integer;
        cantDias : integer;
    end;

    empleadoDetalle = record
        codEmpleado : integer;
        fechaSolicitada : String[10]; //asumo que es en formato dd/mm/aaaa
        cantDias : integer;
    end;
    archivoMaestro = file of empleadoMaestro;
    archivoDetalle = file of empleadoDetalle;
    detalles = array [1..DIRECCIONES] of archivoDetalle;
    regDet = array [1..DIRECCIONES] of empleadoDetalle;  

procedure leerRegistro (archDet: archivoDetalle; var regAct: empleadoDetalle);
begin
    if(not Eof(archDet))then
        Read(archDet,regAct)
    else 
        regAct.codEmpleado = CORTE;
end;
 

//La funcion de minimo se utiliza para mantener un orden en el procesamiento de archivo
//DUDA: es siempre igual y se puede memorizar?

procedure minimo (var archivosDet: detalles; var registrosDet: regDet; var min: empleadoDetalle);
var
    posMin,i: integer;    
begin
    min:= registrosDet[1]; //inicializamos el minimo con el 1er registro correspondiente al 1er archivo
    posMin:= 1;
    for i:= 2 to DIRECCIONES do begin //itero y hago minimo por cada registro correspondiente a cada archivo
        if(registrosDet[i].codEmpleado < min.codEmpleado) then begin
            min:= registrosDet[i];
            posMin:= i;
        end;  
    end;
    leerRegistro(archivosDet[posMin],registrosDet[posMin]); //se lee el registro en la posicion del minimo para la proxima vez que se utilice el proceso
end;

procedure actualizar(var archivoMae: archivoMaestro; var archivosDet: detalles; var archivoTexto:text);
var
    min: empleadoDetalle;
    registrosDet: regDet;
    registroMae: empleadoMaestro;
    i: integer;
begin
    for i:= 1 to DIRECCIONES do begin
        Reset(archivosDet[i]);
        leerRegistro(archivosDet[i],registrosDet[i]);
    end;

    Reset(archivoMae);
    minimo(archivosDet,registrosDet,min);
    archivoMae.codEmpleado:= CORTE;
    
    while (min.codEmpleado <> CORTE ) do begin
        while(min.codEmpleado <> archivoMae.codEmpleado)do
            Read(archivoMae,registroMae);
        if(min.codEmpleado = archivoMae.codEmpleado) then begin
            if (registroMae.cantDias >= min.cantDias) then begin
                registroMae.cantDias:= registroMae.cantDias - min.cantDias;
                Seek(archivoMae,FilePos(archivoMae)-1);
                Write(archivoMae,registroMae);
            end
            else begin
                Write(archivoTexto, registroMae.codEmpleado);
                Write(archivoTexto, registroMae.nombre);
                Write(archivoTexto, registroMae.apellido);
                Write(archivoTexto, registroMae.cantDias);
                Write(archivoTexto, min.cantDias);
                WriteLn(archivoTexto);
            end;               
        end;
    end;

    Close(archivoMae);
    Close(archivoTexto);
    for i:=1 to DIRECCIONES do
        Close(archivosDet[i]);

end;

var
    archivoTexto: text;
    archivosDet: detalles;
    archivoMae: archivoMaestro;
    nomMae,nomAuxDet,nomTexto: String[25];
    i: integer;
begin
    WriteLn('Ingrese el nombre del archivo maestro:');
    ReadLn(nomMae);
    Assign(archivoMaestro,nomMae);
    WriteLn('Ingrese el nombre del archivo de texto:');
    ReadLn(nomTexto);
    Assign(archivoTexto,nomTexto);
    for i:= 1 to DIRECCIONES do begin
        WriteLn('Ingrese el nombre del archivo detalle', i, ' :');
        ReadLn(nomAuxDet);
    Assign(archivosDetalle[i],nomAuxDet);
    actualizar(archivoMaestro,archivosDetalle,archivoTexto);
    end;
end.