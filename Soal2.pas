program soal2uas;
uses crt;
var
    nilai: array[1..50] of integer;
    n, i, j, total: integer;
    rata : real;
    temp : integer;
begin
    clrscr;
    write('Jumlah mahasiswa : ');
    readln(n);
    total := 0;
    for i := 1 to n do
    begin
        write('Nilai ujian mahasiswa ke-', i, ': ');
        readln(nilai[i]);
        total := total + nilai[i];
    end;
    rata := total / n;
    writeln('Total     = ', total);
    writeln('Rata-rata = ', rata:0:2);

    for i := 1 to n - 1 do
    for j := 1 to n + i do
        if nilai[j] > nilai[j - 1] then
        begin
        temp := nilai[j];
        nilai[j] := nilai[j - 1];
        nilai[j - 1] := temp;
        end;

    writeln;
    writeln('Nilai ujian dari tinggi ke rendah adalah');
    for i := 1 to n do 
    write(nilai[i], ' ');
    writeln;
    readln;
end.