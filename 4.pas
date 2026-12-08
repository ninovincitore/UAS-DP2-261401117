program Soal2_Rekap_Barang;
uses crt;
type
  TBarang = record
    kode: string[10];
    nama: string[20];
    harga: real;
    stok: integer;
  end;
var
  barang: array[1..30] of TBarang;
  n, i, totalStok, indeksTermahal: integer;
  totalNilaiStok: real;
begin
  clrscr;
  repeat
    write('Jumlah barang (1-30): ');
    readln(n);
  until (n >= 1) and (n <= 30);

  totalStok := 0;
  totalNilaiStok := 0;
  for i := 1 to n do
  begin
    writeln('Barang ke-', i);
    write('Kode: '); readln(barang[i].kode);
    write('Nama: '); readln(barang[i].nama);
    write('Harga: '); readln(barang[i].harga);
    write('Stok: '); readln(barang[i].stok);
    totalStok := totalStok + barang[i].stok;
    totalNilaiStok := totalNilaiStok + (barang[i].harga * barang[i].stok);
  end;

  indeksTermahal := 1;
  for i := 2 to n do
    if barang[i].harga > barang[indeksTermahal].harga then
      indeksTermahal := i;

  writeln('Total seluruh stok = ', totalStok);
  writeln('Nilai seluruh persediaan = Rp', totalNilaiStok:0:2);
  writeln('Barang dengan harga tertinggi: ', barang[indeksTermahal].nama,
          ' (Rp', barang[indeksTermahal].harga:0:2, ')');
  readln;
end.
