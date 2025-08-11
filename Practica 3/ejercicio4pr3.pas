{Una disquera cuenta con un archivo conteniendo la información de discos(cd) que posee a la
venta. De cada cd se conoce: un código único, nombre álbum, género,artista una descripción
asociada, año de edición y cantidad de copias en stock. Al archivo no tiene orden.
Trimestralmente la disquera actualiza el archivo modificando los discos de los que ya no posee
stock. Implementar un procedimiento que modifique el stock a 0 de los discos obsoletos e informe
por pantalla nombre de álbumes que quedaron sin stock. Se deberá además declarar los tipos de
datos necesarios y la llamada al procedimiento de modificación. Para ello el usuario ingresará por
teclado los códigos de cd que ya no tienen stock.
Además, se deberá implementar la compactación del archivo, es decir un procedimiento que
reciba el archivo de discos y elimine físicamente los discos que no tienen stock.}


//hago una baja logica modificando el stock de cada disco (que el usuario ingresa por teclado) a 0 e informo por pantalla el nombre de los albumes
// despues de esto debemos hacer una baja fisica para compartar el archivo (DUDA: CUENTA COMO BAJA FISICA SI CREO UN ARCHIVO ADICIONAL CON AQUELLOS QUE NO TIENEN LA MARCA???)
// para la baja fisica voy a usar el criterio de intercambiar el ultimo registro por el registro actual (que tiene la marca) y truncar el archivo

program ejercicio4pr3;
const 
    CORTE = 99999;
    BAJA = 0;
type
    cadena = string[25];
    cd = record
        cod:integer;
        nomAlbum: cadena;
        genero: cadena;
        artista: cadena;
        descripcion: cadena;
        anioEdicion: integer;
        stock: integer;
    end;
    archivo = file of cd;

procedure bajaLogica(var arch: archivo; codigoBorrar: integer);
var
    regAct : cd;
begin
    WriteLn('Nombre de albumes sin stock:');
    regAct.cod := 1111111111111;
    Reset(arch);
    while(not Eof(arch) and (codigoBorrar <> CORTE))do begin
        while(regAct.cod <> codigoBorrar)do
            Read(arch,regAct);
        if(regAct.cod = codigoBorrar)then begin
            regAct.stock := BAJA;
            Seek(arch,FilePos(arch) - 1);
            Write(arch,regAct);
            WriteLn(regAct.nomAlbum); //Informo nombre del album 
        end;  
    end;
    Close(arch);
  
end;    

procedure bajaFisica(var arch: archivo);
var
    regAct,regAux: cd;
    posABorrar,cantBorrados: integer;
    
begin
    cantBorrados := 0; //idea de leo para truncar, al momento de realizar el truncate hago (filesize - cantBorrados + 1) para eliminar fisicamente los registros que ya no sirven
    Reset(arch);
    
    while(not Eof(arch))do begin
        while(regAct.stock <> BAJA )do
            Read(arch,regAct);    
        if(regAct.stock = BAJA)then begin
            posABorrar:= FilePos(arch);
            Seek(arch,FileSize() - (cantBorrados + 1)); //me posiciono en el ultimo registro
            Read(arch,regAux);
            Seek(arch,posABorrar);
            Write(arch,regAux); //sobreescribo registro a borrar con el ultimo registro
            cantBorrados:=  cantBorrados + 1;
        end;
    end;
    
    Seek(arch, FileSize(arch) - (cantBorrados + 1));
    Truncate(arch);
    Close(arch);
end;

var
    arch: archivo;
    nombreArchivo: cadena;
    codigoD: integer;
begin
    codigoD:= 1;
    WriteLn('Ingrese el nombre del archivo con la informacion de los discos');
    ReadLn(nombreArchivo);
    Assign(arch,nombreArchivo);
    while (codigoD <> 0) do begin
        WriteLn('Ingrese el codigo de disco sin stock para realizar la baja en el archivo (99999 para salir):');
        ReadLn(codigoD);
        bajaLogica(arch,codigoD);
    end;
    bajaFisica(arch);
end.