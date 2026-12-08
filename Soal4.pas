program Soal4;
uses crt;

type TNasabah= record
noREK : String;
nama : string;
SaldoAwal : longint;
Setoran : longint;
SaldoAkhir : longint;
end;

Apalah = array [1..30] of TNasabah;

var
Daftar : Apalah;
  n,i: integer;
  jawaban: char;

begin
  clrscr;
  n:=0;
  repeat
  n:=n+1;
    writeln;
    writeln('=== ISI NASABAH ke ',n,' ===');
   with Daftar[n] do
begin
 write('No Rekening : '); readln(noREK);
 write('Nama Nasabah : '); readln(nama);
 write('Saldo Awal : Rp '); readln(SaldoAwal);
 write('Setoran : Rp '); readln(Setoran);
SaldoAkhir:= SaldoAwal + Setoran;
 writeln('Saldo Akhir : Rp ', SaldoAkhir);
end;
     write('Mau nambah nasabah lagi? (y/n)'); readln(jawaban);
     until (jawaban='n') or (n=30);
   
  readln;
end.
