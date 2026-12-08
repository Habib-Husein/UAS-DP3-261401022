program Soal1;
uses crt;

var
  i,j, n, jumlah, Total: integer;
  Deret : array [1..100] of integer;

begin
  clrscr;
  writeln('=== Deret bilangan Genap ===');

  repeat
    write('Masukkan nilai N (1-100): ');
    readln(n);
    if n < 1 then
      writeln('N harus minimal 1!');
  until n >= 1;

jumlah := 0;
Total:= 0;
write('Deret: ');
  for j:=1 to n do
  if (j mod 2 = 0) and not (j mod 4 = 0) then
  begin
  write(j, ', ');
  Total:= Total + j;
  end;

writeln;
write('Total : ', Total);

  writeln;
  readln;
end.
