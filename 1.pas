program validasi;
uses crt;
var
  n, i, j: integer;
begin
  clrscr;
  repeat
    write('Masukkan niali N: ');
    readln(n);
    if (3 > n) and (n > 20) then
      writeln('Input tidak valid! Masukkan N antara 3 - 20.');
  until (n >= 3) and (n <= 20);

    begin
    for i to 1 do;
    if (i = 1) then
        write('Angka', 1);
    if (i = n) then
        write('Angka', i);
    if (j = 1) then
        write('Angka', j);
    if (j = n) then
        write('Angka', n); 
    else 
        write('-');
    end.
  readln;
end.
