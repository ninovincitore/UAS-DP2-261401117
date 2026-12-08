program Soal2_Penjualan;
uses crt;
var
  penjualan: array[1..30] of real;
  i, hariTertinggi: integer;
  total, rataRata: real;
begin
  clrscr;
  total := 0;
  for i := 1 to 30 do
  begin
    write('Penjualan hari ke-', i, ' (Rp): ');
    readln(penjualan[i]);
    total := total + penjualan[i];
  end;

  hariTertinggi := 1;
  for i := 2 to 30 do
    if penjualan[i] > penjualan[hariTertinggi] then
      hariTertinggi := i;

  rataRata := total / 7;
  writeln('Total penjualan = Rp', total:0:2);
  writeln('Rata-rata penjualan = Rp', rataRata:0:2);
  writeln('Penjualan tertinggi pada hari ke-', hariTertinggi,
          ' sebesar Rp', penjualan[hariTertinggi]:0:2);
  readln;
end.