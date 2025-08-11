{Se desea actualizar un archivo maestro a partir de 500 archivos detalle de votos de localidades
Cada archivo contiene codigo de provincia, codigo de localidad, cantidad de votos validos,
cantidad de votos en blanco y cantidad total de votos anulados. El archivo se encuentra ordenado
por codigo de provincia
Realizar la actualizacion de archivo maestro con la informacion de los archivos detalles. Ademas al final
se debe informar en un archivo de texto denominado cantidad-votos-04.07-2023.txt la cantidad de archivos procesados, 
la cantidad total de votos validos , cantidad de votos en blanco y cantidad total de votos anulados de los archivos detalles
con el siguiente formato
Cantidad de archivos procesados: --
Cantidad total de votos: --
Cantidad de votos validos: --
Cantidad de votos anulados: --
Cantidad de votos en blanco: --
Se debe realizar el programa completo con sus declaraciones de tipo
}

program tercerafecha4a7a2023;
const 
    CANTLOCALIDADES = 500;
    ALTO = 999999;
type
    cadena = String[25];
    registroMaestro = record
        codProv: integer;
        nombreProv: cadena;
        cantTotalVotosVal: integer;
        cantTotalVotosBlan: integer;
        cantTotalVotosAnu: integer;
    end;
    registroDetalle = record
        codProv: integer;
        codLoc: integer;
        cantVotosVal: integer;
        cantVotosBlan: integer;
        cantVotosAnu: integer;
    end;
    archivoMaestro = file of registroMaestro;
    archivoDetalle = file of registroDetalle;
    registrosDetalle = array[1..CANTLOCALIDADES] of registroDetalle;
    archivosDetalle = array[1..CANTLOCALIDADES] of archivoDetalle; 


procedure leer(var det : archivoDetalle; var reg: registroDetalle);
begin
    if (not Eof(det)) then
        read(det,reg)
    else 
        reg.codProv = ALTO;
end;

procedure minimo(var det: archivosDetalle; var regDet: registrosDetalle; var min: registroDetalle);
var
    posMin : integer;
begin
    min:= regDet[1];
    posMin:= 1;
    for i:=2 to CANTLOCALIDADES do begin
        if (regDet[i].codProv < min.codProv or (regDet[i].codProv = min.codProv and regDet[i].codLoc < min.codLoc ))then begin
            min := regDet[i];
            posMin := i;
        end;  
    end; 
    leer(det[posMin], regDet[posMin]);
end;

procedure actualizar(var maestro: archivoMaestro; var det: archivosDetalle; var texto:Text);
var
    min: registroDetalle;
    regMae: registroMaestro;
    regDet: registrosDetalle;
    cantArch,cantVotos,cantVotosVal,cantVotosBlan,cantVotosAnu,provAct,i : integer; //es necesario provActual????
begin
    cantVotos:= 0;
    cantVotosVal:= 0;
    cantVotosBlan:= 0;
    cantVotosAnu:= 0;
    Reset(maestro);
    for i:= 1 to CANTLOCALIDADES do begin
      Reset(det[i]);
    end;
    for i:= 1 to CANTLOCALIDADES do begin
      leer(det[i],regDet[i]);
    end;
    regMae.codProv := ALTO;
    minimo(det,regDet,min);
    cantArch:= 1;
    while(min.codProv <> ALTO) do begin
        provAct := min.codProv;
        while(min.codProv <> regMae.codProv)do
            Read(maestro,regMae);
        if (min.codProv = regMae.codProv)then begin
            while (provAct = min.codProv) do begin
                regMae.cantTotalVotosVal := regMae.cantTotalVotosVal + min.cantVotosVal;
                regMae.cantTotalVotosBlan := regMae.cantTotalVotosBlan + min.cantVotosBlan;
                regMae.cantTotalVotosAnu := regMae.cantTotalVotosAnu + min.cantVotosAnu;
                cantVotos:= cantVotos + min.cantVotosVal + min.cantVotosBlan + min.cantVotosAnu;
                cantVotosVal:= cantVotosVal + min.cantVotosVal;
                cantVotosBlan:= cantVotosBlan + min.cantVotosBlan;
                cantVotosAnu:= cantVotosAnu + min.cantVotosAnu;
                minimo(det,regDet,min);
                cantArch:= cantArch +1;
            end;
            Seek(maestro, FilePos(maestro) - 1);
            Write(maestro, regMae);
        end;
    end;

    for i:= 1 to CANTLOCALIDADES do begin
        Close(det[i]);
    end;
    Close(maestro);

    Rewrite(texto);
    Writeln(texto,'Cantidad de archivos procesados: ', cantArch);
    Writeln(texto,'Cantidad total de votos: ', cantVotos);
    Writeln(texto,'Cantidad de votos validos: ', cantVotosVal);
    Writeln(texto,'Cantidad de votos anulados: ', cantVotosAnu);
    Writeln(texto,'Cantidad de votos en blanco: ', cantVotosBlan);
    Close(texto);
end;

//programa principal
var
    maestro: archivoMaestro;
    det: archivosDetalle;
    texto: Text;
    i: integer;
    nombreDetalle,nombreMaestro: cadena;
begin
    WriteLn('Ingrese nombre de archivo maestro:');
    ReadLn(nombreMaestro);
    Assign(maestro,nombreMaestro);
    for i:= 1 to CANTLOCALIDADES do begin
        WriteLn('Ingrese nombre del archivo detalle ',i,':');
        ReadLn(nombreDetalle);
        Assign(det[i],nombreDetalle);
    end;
    Assign(texto,'cantidad-votos-04.07-2023.txt');
    actualizar(maestro,det,texto); 
end.