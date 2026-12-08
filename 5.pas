program Soal1_Kalkulator_Menu;
uses crt;
var
  pilihan: integer;
  a, b, c, d, e, f: real;
begin
  repeat
    clrscr;
    write('Masukkan Nama barang pertama: '); readln(e);
    write('Masukkan Nama barang kedua:  '); readln(f);
    write('jumlah stok: '); readln(a);
    write('jumlah stok: '); readln(b); 
    write('Masukkan harga barang pertama: '); readln(c);
    write('Masukkan harga barang kedua: '); readln(d); 

    writeln('=== KALKULATOR BARANG ===');
    writeln('1. Hitung total Harga');
    writeln('2. Hitung kembalian');
    writeln('3. Status');
    writeln('4. Keluar');
    write('Pilihan: ');
    readln(pilihan);

    case pilihan of
      1..3:
        begin
          case pilihan of
            1: writeln('Total harga = ', (c + d):0:2);
            2: writeln('Total kembalian = ', (c - d):0:2);
            3: writeln('Status = ', a, b);
               else
                 writeln('Error: pembagi tidak boleh nol.');
          end;
        end;
      4: writeln('Program selesai.');
    else
      writeln('Pilihan tidak tersedia.');
    end;
    if pilihan <> 4 then
    begin
      writeln('Tekan Enter untuk kembali ke menu...');
      readln;
    end;
  until pilihan = 4;
end.
