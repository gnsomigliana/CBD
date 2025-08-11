{Se cuenta con un archivo que almacena información sobre especies de plantas originarias de
Europa, de cada especie se almacena: código especie, nombre vulgar, nombre científico, altura
promedio, descripción y zona geográfica. El archivo no está ordenado por ningún criterio.
Realice un programa que elimine especies de plantas trepadoras. Para ello se recibe por
teclado los códigos de especies a eliminar.
a. Implemente una alternativa para borrar especies, que inicialmente marque los
registros a borrar y posteriormente compacte el archivo, creando un nuevo archivo
sin los registros eliminados.
b. Implemente otra alternativa donde para quitar los registros se deberá copiar el
último registro del archivo en la posición del registro a borrar y luego eliminar del
archivo el último registro de forma tal de evitar registros duplicados.
Nota: Las bajas deben finalizar al recibir el código 100000}

program ejercicio1pr3;
const CORTE = 100000;
    BAJA = '@';
type
    cadena = string[25];
    especie = record
        cod: integer;
        nombreVul: cadena;
        nombreCien: cadena;
        alturaProm: real;
        descrip: cadena;
        zonaGeo: cadena; 
    end;
    arch = file of especie;

//proceso general para eliminar especie, va a tener dentro un proceso para la baja logica en el que se marquen los registros
//dentro de eliminarEspecie vamos a crear el archivo nuevo, iterando sobre el archivo y preguntando si tiene la marca

//inciso a

procedure eliminarEspecieA(var archivo, archivoCompacto: arch);
var
    regAct: especie;
    codABorrar: Integer; 
begin
    WriteLn('Ingrese el codigo de la especie a borrar: ');
    ReadLn(codABorrar);
    Reset(archivo);
    Reset(archivoCompacto);
    
    while (codABorrar <> CORTE) do
        //marcamos los elementos con el proceso de baja logica
        bajaLogica(archivo,codABorrar);

    //recorro el archivo nuevamente y creo el otro archivo
    Seek(archivo,0);
    while (not Eof(archivo)) do begin
        Read(archivo,regAct);
        if(regAct.nombreVul = BAJA)then
            Write(archivoCompacto,regAct); 
    end;
    
    Close(archivo);
    Close(archivoCompacto);
end;


procedure bajaLogica(var archivo: arch; codABorrar: integer); //UTILIZAMOS EL CAMPO NOMBRE VULGAR (nombreVul) para dejar la marca
var
    regAct: especie;
begin
    regAct.cod := 0; //inicializamos el codigo del registro para entrar en el bucle  
    while(not Eof(archivo) and regAct.cod <> codABorrar)do
        Read(archivo, regAct);
    if (regAct.cod = codABorrar ) then begin
        regAct.nombreVul = BAJA; 
        Seek(archivo,FilePos(archivo) - 1);
        Write(archivo,regAct);
    end;
end;


//para el inciso b

procedure eliminarEspecieB(var archivo: arch);
var
    codABorrar: Integer; 
begin
    WriteLn('Ingrese el codigo de la especie a borrar: ');
    ReadLn(codABorrar);
    Reset(archivo);
    while (codABorrar <> CORTE) do
        bajaFisica(archivo,codABorrar);
    
    Close(archivo);
end;

procedure bajaFisica(archivo : arch; codABorrar : integer);
var
    regAct, regAux: especie;
    posABorrar: Integer;
begin
    regAct.cod := 0;
    while (not (Eof(archivo)) and regAct.cod <> codABorrar) do
        Read(archivo,regAct);
    if (regAct.cod = codABorrar) then begin
        posABorrar:= FilePos(archivo) - 1; //Guardo posicion a borrar (en realidad no lo borramos sino lo reemplazamos por el ultimo registro)
        Seek(archivo,FileSize(archivo) - 1); //Nos posicionamos en el ultimo registro
        Read(archivo,regAux); //Me guardo ultimo registro
        Seek(archivo,posABorrar); //Me posiciono en la posicion a borrar
        Write(archivo,regAux); // Sobreescribo el registro a borrar con el ultimo registro
        Seek(archivo,FileSize(archivo) - 1); //IMPORTANTE: ME POSICIONO EN EL ULTIMO REGISTRO PARA TRUNCAR EL ARCHIVO (INCLUSIVE EL ULTIMO) 
        Truncate(archivo); // Trunco el archivo borrando todo a partir de donde estoy parado inclusive
    end;
end;


var
    codABorrar: Integer;
    nombreArch,nombreCompacto: cadena;
    archivo,archivoCompacto : arch;
begin

    WriteLn('Ingrese el nombre del archivo original: ');
    ReadLn(nombreArch);
    WriteLn('Ingrese el nombre del archivo compactado: ');
    ReadLn(nombreCompacto);
    Assign(archivo,nombreArch);
    Assign(archivoCompacto,nombreCompacto);
    eliminarEspecieA(arch,archivoCompacto);
    eliminarEspecieB(archivo);
end.