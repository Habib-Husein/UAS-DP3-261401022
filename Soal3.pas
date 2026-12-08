program Soal3;
uses crt;

function HitungBungaSaldo (saldo: longint): longint;
begin
if saldo >=1000000 then
HitungBungaSaldo := 5
else 
HitungBungaSaldo := 5;
end;

procedure TampilkanSaldoAkhir;
var
nama: string;
saldo_gw: longint;
bunga, Nasi, saldo_akhir : real;
begin
writeln('==== Silakan Isi Untuk Data Lebih Lanjut ====');
writeln('========== Untuk Data Tabungan And ==========');
write('Nama : '); readln(nama);
write('Saldo  : Rp '); readln(saldo_gw);
Nasi := HitungBungaSaldo(saldo_gw);
bunga:= Nasi * 0.01;
writeln('Selamat Anda Mendapat Bunga Sebesar  : ',Nasi:0:0,'%' );
saldo_akhir:= saldo_gw + saldo_gw * bunga ;
writeln('Total Saldo Anda Sekarang Adalah : Rp ', saldo_akhir:0:2);
readln;
end;



begin
  clrscr;

TampilkanSaldoAkhir;

  readln;
end.
