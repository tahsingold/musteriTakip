program TakipUygulamasi;

uses
  Vcl.Forms,
  Anasayfa in 'Anasayfa.pas' {Form1},
  musteriGoster in 'musteriGoster.pas' {Form2},
  musteriEkle in 'musteriEkle.pas' {Form3},
  musteriVeriEkle in 'musteriVeriEkle.pas' {Form4},
  veriTabani in 'veriTabani.pas' {dbCon: TDataModule},
  urun in 'urun.pas' {Form6},
  ozelkod in 'ozelkod.pas' {Form7};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TForm4, Form4);
  Application.CreateForm(TdbCon, dbCon);
  Application.CreateForm(TForm6, Form6);
  Application.CreateForm(TForm7, Form7);
  Application.CreateForm(TForm7, Form7);
  Application.Run;
end.
