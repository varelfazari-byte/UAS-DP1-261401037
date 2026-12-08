program soal3uas;
uses crt;
var
    tugas, uas, rata : array[1..5] of real;
    n, i : integer;
    nama : string;
begin
    clrscr;
    repeat
    write('Jumlah mahasiswa (1-5): ');
    readln(n);
    until (n >= 1) and (n <= 5);

    for i := 1 to n do
    begin
    writeln('Mahasiswa ke-', i);
    write('  Nama Mahasiswa : '); readln(nama);
    write('  Nilai Tugas : '); readln(tugas[i]);
    write('  Nilai UAS   : '); readln(uas[i]);
    rata[i] := (tugas[i] +  uas[i]) / 2;
    end;

    for i := 1 to n do
    begin
    write(nama[i], tugas[i]:8:2, uas[i]:8:2, rata[i]:11:2, '  ');
    if rata[i] >= 65 then
        writeln('Lulus')
    else
        writeln('Tidak Lulus');
    end;
    readln;
end.