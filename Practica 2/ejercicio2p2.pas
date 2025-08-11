{Se necesita contabilizar los CD vendidos por una discográfica. Para ello se dispone de
un archivo con la siguiente información: código de autor, nombre del autor, nombre
disco, género y la cantidad vendida de ese CD. Realizar un programa que muestre un
listado como el que se detalla a continuación. Dicho listado debe ser mostrado en
pantalla y además listado en un archivo de texto. En el archivo de texto se debe listar
nombre del disco, nombre del autor y cantidad vendida. El archivo origen está
ordenado por código de autor, género y nombre disco.

Formato de archivo de texto
Autor: _____
Género: ----------
Nombre Disco: ---------- cantidad vendida: ------------
Nombre Disco: ---------- cantidad vendida: ------------
Total Género:
Género:----------
Nombre Disco: ---------- cantidad vendida: ------------
…….
Total Autor:
Total Discográfica:

}

program ejercicio2p2;
const CORTE = 9999999;
type
    infoCD = record
        codAutor: integer;
        nomAutor: String[25];
        nombreDisco: String[25];
        genero: String[25];
        cantV: integer;     
    end;
    archivoCD = file of infoCD;

procedure leerRegistro (var archivoOrigen: archivoCD; var reg: infoCD);
begin
    if (not Eof(nomOrigen)) then
        Read(nomOrigen, reg)
    else    
        reg.codAutor:= CORTE;
end;

procedure generarArchivoDeTexto (var archivoOrigen: archivoCD; var archivoTexto: Text);
var
    reg: infoCD;
    codAutorAct,cantVentas,cantVentasTotal:integer;
    generoAct: String[25];
    nombreDiscoAct: String[25];
begin
   Reset(archivoOrigen);
   Reset(archivoTexto);
   leerRegistro(archivoOrigen,reg); 
   while (reg.codAutor <> CORTE) do begin
        codAutorAct:= reg.codAutor;
        cantVentasTotal:= 0;
        while (codAutorAct = reg.codAutor) do begin
            generoAct:= reg.genero;
            while (generoAct = reg.genero) do begin
                nombreDiscoAct:= reg.nombreDisco;
                cantVentas:= 0;
                while (nombreDiscoAct = reg.nombreDisco) do begin
                    cantVentas:= cantVentas + reg.cantV;
                    leerRegistro(archivoOrigen,reg)  
                end;
            end;
        end;
   end;


   Close(archivoOrigen);
   Close(archivoTexto);

end;

var
    archivoTexto: Text;
    archivoOrigen: archivoCD;
    nomOrigen, nomTexto: String[25];

begin
    WriteLn('Ingrese el nombre del archivo de origen:');
    ReadLn(nomOrigen);
    Assign(archivoOrigen,nomOrigen);

    WriteLn('Ingrese el nombre del archivo de texto:');
    ReadLn(nomTexto);
    Assign(archivoTexto,nomTexto);
    generarArchivoDeTexto(archivoOrigen,archivoTexto);



end.