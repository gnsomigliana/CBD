{Una zapatería cuenta con 20 locales de ventas. Cada local de ventas envía un listado
con los calzados vendidos indicando: código de calzado, número y cantidad vendida
del mismo.
El archivo maestro almacena la información de cada uno de los calzados que se
venden, para ello se registra el código de calzado, número, descripción, precio unitario,
color, el stock de cada producto y el stock mínimo.
Escriba el programa principal con la declaración de tipos necesaria y realice un
proceso que reciba los 20 detalles y actualice el archivo maestro con la información
proveniente de los archivos detalle. Tanto el maestro como los detalles se encuentran
ordenados por el código de calzado y el número.
Además, se deberá informar qué calzados no tuvieron ventas y cuáles quedaron por
debajo del stock mínimo. Los calzados sin ventas se informan por pantalla, mientras
que los calzados que quedaron por debajo del stock mínimo se deben informar en un
archivo de texto llamado calzadosinstock.txt.
Nota: tenga en cuenta que no se realizan ventas si no se posee stock.
}


program ejercicio3pr2;
const
    ALTO = 9999999999;
type 
    cadena = String[];
    calzadoMaestro = record
        cod: integer;
        numero: integer;
        descripcion = String[];
        precioUnitario : real;
        color : cadena;
        stock : integer;
        stockMin : integer;
    end;    
    calzadoDetalle = record
        cod: integer;
        numero: integer;
        cantVentas: integer;
    end;
    archivoMaestro = file of calzadoMaestro;
    archivoDetalle = file of calzadoDetalle;
    det = array [1..20] of archivoDetalle;
    regDet = array [1..20] of calzadoDetalle;

procedure leer(var archDet: archivoDetalle; var reg: calzadoDetalle);
begin
    if(not Eof(archivoDetalle)) then
        Read(archivoDetalle, reg)
    else
        reg.cod := ALTO;
end;

procedure minimo(var det: det ; var reg: regDet ; var min: calzadoDetalle);
var
    posMin : integer;
begin
    min.cod := reg[1].cod;
    posMin := 1;
    for i:= 2 to 20 do begin
        if(reg[i].cod < min.cod) then begin
            min.cod := reg[i].cod;
            posMin := i;
        end;
    end; 
    leer(det[posMin],reg[posMin]);
end;

procedure actualizar(var maestro: archivoMaestro; var det: det; var regDet: regDet);
var
    i: integer;
    regMae: calzadoMaestro;
    min : calzadoDetalle;
begin
    Reset(maestro);
    for i:= 1 to 20 do begin
        Reset(det[i]);
    end;
    for i:= 1 to 20 do begin
        leer(det[i],regDet[i]);
    end;
    minimo(det,regDet,min);
    regMae.cod = ALTO;
    
    while(min.cod <> ALTO) do begin
        while(min.cod <> regMae.cod) do
            Read(maestro, regMae);
        if(min.cod = regMae.cod) then begin
            regMae.stock := regMae.stock - min.cantVentas;
            minimo(det,regDet,min);  
        end;
        Seek(maestro, FilePos(maestro) -1);
        Write(maestro,regMae);
    end;

    for i:= 1 to 20 do begin
        Close(det[i]);
    end;
    Close(maestro);
end;

//Nota: tenga en cuenta que no se realizan ventas si no se posee stock.
procedure informar(var maestro: archivoMaestro; var archivoTexto: Text);
var
    regMae: calzadoMaestro;
begin
    WriteLn('Codigos de productos sin ventas:');
    Reset(maestro);
    Reset(archivoTexto);
    while (not Eof(archivoMaestro)) do begin
        Read(maestro, regMae);
        if (regMae.stock = 0) then
            WriteLn(regMae.cod)  
        else if (regMae.stock < regMae.stockMin) then begin
            WriteLn(archivoTexto,regMae.cod);
        end;
    end;
    Close(archivoTexto);
    Close(maestro);
  
end;

//programa principal
var
    maestro: archivoMaestro;
    detalles: det;
    regDetalles: regDet;
    nombreMaestro,nombreDetalle: cadena;
    archivoTexto: text; 
    i: integer;

begin
    WriteLn('Ingrese el nombre del archivo maestro');
    ReadLn(nombreMaestro);
    Assign(archivoMaestro,nombreMaestro);
    for i:= 1 to 20 do begin
        WriteLn('Ingrese el nombre del archivo detalle ', i);
        ReadLn(nombreDetalle);
        Assign(det[i],nombreDetalle);
    end;
    Assign(archivoTexto,'calzadosintstock.txt');
    actualizar(maestro,detalles,regDetalles);
    informar(maestro,archivoTexto);
end.

//obs: podria haber definido la constante CANTDETALLES = 20 para mayor legibilidad