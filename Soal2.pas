program MenuATMSederhana;
uses crt;

const
  SALDO_AWAL = 1000000;
  SALDO_MINIMAL = 50000;
  KELIPATAN_TARIK = 50000;

var
  saldo: longint;
  pilihan: integer;

procedure CekSaldo;
begin
  writeln('Saldo Anda saat ini: Rp', saldo);
end;

procedure SetorTunai;
var
  nominal: longint;
begin
  write('Masukkan nominal setor (Rp): ');
  readln(nominal);
  if nominal <= 0 then
    writeln('Gagal: Nominal setor harus lebih dari Rp0!')
  else
  begin
    saldo := saldo + nominal;
    writeln('Setor berhasil. Saldo terbaru: Rp', saldo);
  end;
end;

procedure TarikTunai;
var
  nominal: longint;
begin
  write('Masukkan nominal tarik (kelipatan Rp', KELIPATAN_TARIK, '): ');
  readln(nominal);

  if nominal <= 0 then
    writeln('Gagal: Nominal tarik harus lebih dari Rp0!')
  else if nominal mod KELIPATAN_TARIK <> 0 then
    writeln('Gagal: Nominal tarik harus kelipatan Rp', KELIPATAN_TARIK, '!')
  else if saldo - nominal < SALDO_MINIMAL then
    writeln('Gagal: Saldo tidak mencukupi (saldo mengendap minimal Rp', SALDO_MINIMAL, ').')
  else
  begin
    saldo := saldo - nominal;
    writeln('Penarikan berhasil. Saldo tersisa: Rp', saldo);
  end;
end;

begin
  clrscr;
  saldo := SALDO_AWAL;

  repeat
    writeln;
    writeln('=== MENU ATM SEDERHANA ===');
    writeln('1. Cek Saldo');
    writeln('2. Setor Tunai');
    writeln('3. Tarik Tunai');
    writeln('4. Keluar');
    write('Pilih menu (1-4): ');
    readln(pilihan);

    case pilihan of
      1: CekSaldo;
      2: SetorTunai;
      3: TarikTunai;
      4: writeln('Terima kasih telah menggunakan ATM.');
    else
      writeln('Pilihan tidak valid! Pilih 1 sampai 4.');
    end;
  until pilihan = 4;

  readln;
end.
