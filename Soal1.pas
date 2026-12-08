program  soal1uas;
uses crt;
var 
    baris : array[1..10] of integer;
    i, n, j : integer;
begin
    clrscr;
    repeat
        write('Masukkan banyak baris : ');
        readln(n); 
    until (n >= 1) and (n <= 10);

    for i := 1 to n do 
    begin
        for j := 1 to i do
        write(j);
        writeln;
    end;
end.