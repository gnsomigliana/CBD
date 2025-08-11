{ Una federación de competidores de running organiza distintas carreras cada mes.
Cada carrera cuenta con DNI de corredor, apellido, nombre, kilómetros que corrió, y si
ganó o no la carrera (valor 1 indica que ganó, y valor 0 indica que no ganó la carrera)
Puede haber distintas cantidades de carreras en el mes. Para el mes de abril se
organizaron 5 carreras.
Escriba el programa principal con la declaración de tipos necesaria y realice un
proceso que reciba los 5 archivos y genere el archivo maestro con la siguiente
información: DNI, apellido, nombre, kilómetros totales y cantidad de carreras ganadas.
Todos los archivos se encuentran ordenados por DNI del corredor. Cada persona
puede haber corrido una o más carreras}

program ejercicio9pr2;
const ALTO = 99999;
    CANTCARRERAS = 5;
type
    cadena = String[25];
    carreraMaestro = record
        DNI: integer;
        apellido: cadena;
        nombre: cadena;
        kmTotales: integer;
        carrerasGanadas: integer; 
    end;
    carreraDetalle = record
        DNI: integer;
        apellido: cadena;
        nombre: cadena;
        km: integer;
        ganada: integer; 
    end;
    archivoMaestro = file of carreraMaestro;
    archivoDetalle = file of carreraDetalle;
    detalles = array[1..CANTCARRERAS] of archivoDetalle;
    regDetalles = array[1..CANTCARRERAS] of carreraDetalle;

procedure leer(var archDet: archivoDetalle; var regDet: carreraDetalle);
begin
    if (not Eof(archDet)) then
        read(archDet, regDet)
    else
        regDet.DNI := ALTO;
end;

procedure minimo(var det: detalles; var regDet: regDetalles; var min: carreraDetalle);
var
    posMin,i: integer;
begin
    min.DNI := regDet[1].DNI;
    posMin:= 1;
    for i:= 2 to CANTCARRERAS do begin
        if(regDet[i].DNI < min.DNI) then begin
            min.DNI := regDet[i].DNI;
            posMin := i;
        end;
    end;
    leer(det[posMin], regDet[posMin]);
end;

procedure merge(var maestro: archivoMaestro; var det: detalles; var regDet: regDetalles);
var
    i: integer
    regMae: carreraMaestro;
    min: carreraDetalle;

begin
    Rewrite(maestro);
    for i:= 1 to CANTCARRERAS do begin
        Reset(det[i]);
    end;
    for i:= 1 to CANTCARRERAS do begin
        leer(det[i],regDet[i]);
    end;
    minimo(det,regDet,min);
    while (min.DNI <> ALTO) do begin
        regMae.DNI := min.DNI;
        regMae.apellido := min.apellido;
        regMae.nombre := min.nombre;
        regMae.kmTotales := 0;
        regMae.carrerasGanadas := 0;

        while (min.DNI = regMae.DNI) do begin
            regMae.kmTotales := regMae.kmTotales + min.km;
            if (min.ganada = 1) then
                regMae.carrerasGanadas := regMae.carrerasGanadas + 1;
            minimo(det,regDet,min);  
        end;
        Write(maestro,regMae);
    end;

    for i:= 1 to CANTCARRERAS do begin
        Close(det[i]);
    end;
    Close(maestro);
end;


//programa principal 
var
    maestro: archivoMaestro;
    archDetalles: detalles;
    registrosDetalles: regDetalles;
    nombreDetalle,nombreMaestro: cadena;
    i: integer;
begin
    Writeln('Ingrese el nombre del archivo maestro:');
    ReadLn(nombreMaestro);
    Assign(maestro,nombreMaestro);
    for i:= 1 to CANTCARRERAS do begin
        Writeln('Ingrese el nombre del archivo detalle ',i);
        ReadLn(nombreDetalle);
        Assign(archDetalles[i],nombreDetalle);
    end;
    merge(maestro,archDetalles,registrosDetalles);
end.