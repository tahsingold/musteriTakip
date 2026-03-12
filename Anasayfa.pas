unit Anasayfa;

interface

uses
  Winapi.Windows, Winapi.ShellAPI, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DbxSqlite, Data.FMTBcd, Data.DB,
  Vcl.DBCGrids, Vcl.Grids, Vcl.DBGrids, Data.SqlExpr, Vcl.StdCtrls, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, musterigoster, musteriEkle, tercihler, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat,
  veriTabani, Vcl.Menus,urun,ozelkod;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Edit1: TEdit;
    Button2: TButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    Button3: TButton;
    PopupMenu1: TPopupMenu;
    Urunler1: TMenuItem;
    Ozelkod1: TMenuItem;
    DarAktar1: TMenuItem;
    SaveDialog1: TSaveDialog;




    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Urunler1Click(Sender: TObject);
    procedure Ozelkod1Click(Sender: TObject);
    procedure DarAktar1Click(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  Form1: TForm1;


implementation

{$R *.dfm}



procedure TForm1.Button1Click(Sender: TObject);
begin
  var text := Edit1.text;
  dbcon.veriGetir(text);

end;


procedure TForm1.Button2Click(Sender: TObject);
begin
  PopupMenu1.Popup(Mouse.CursorPos.X,Mouse.CursorPos.Y);
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Form3.ShowModal;
  dbcon.veriGetir();
end;

procedure TForm1.DarAktar1Click(Sender: TObject);
var
  SL: TStringList;
  i: Integer;
  DosyaYolu: string;
  RaporQuery: TFDQuery;
begin
  RaporQuery := TFDQuery.Create(nil);
  try
    RaporQuery.Connection := dbCon.FDConnection1;

    // --- TÜM DATALARI ÇEKEN SQL SORGUSU (WHERE FÝLTRESÝ YOK) ---
    RaporQuery.SQL.Text :=
      'SELECT ' +
      '  m.musteri_ad AS "Ad", ' +
      '  m.musteri_soyad AS "Soyad", ' +
      '  o.ozelkod_ad AS "Özel Kod / Grup", ' +
      '  u.urun_ad AS "Ürün", ' +
      '  g.islem AS "Ýþlem Türü", ' +
      '  g.adet AS "Adet", ' +
      '  g.tarih AS "Ýþlem Tarihi" ' +
      'FROM girdiCikti g ' +
      'LEFT JOIN musteri m ON g.musteri_no = m.musteri_no ' +
      'LEFT JOIN ozelkod o ON m.ozelkod_no = o.ozelkod_no ' +
      'LEFT JOIN urun u ON g.urun_no = u.urun_no ' +
      'ORDER BY m.musteri_ad ASC, g.tarih DESC'; // Önce isme göre, sonra en yeni tarihe göre sýralar

    RaporQuery.Open;

    if RaporQuery.IsEmpty then
    begin
      ShowMessage('Sistemde dýþarý aktarýlacak hiçbir veri bulunamadý!');
      Exit;
    end;

    // --- KAYDETME PENCERESÝ AYARLARI ---
    SaveDialog1.Title := 'Tüm Verileri Excel Olarak Kaydet';
    SaveDialog1.Filter := 'Excel XML Tablosu|*.xml';
    SaveDialog1.DefaultExt := 'xml';
    SaveDialog1.FileName := 'Rapor.xml'; // Varsayýlan genel dosya adý

    if SaveDialog1.Execute then
    begin
      DosyaYolu := SaveDialog1.FileName;
      SL := TStringList.Create;
      try
        // --- EXCEL ÇALIÞMA KÝTABI (WORKBOOK) BAÞLIKLARI ---
        SL.Add('<?xml version="1.0"?>');
        SL.Add('<?mso-application progid="Excel.Sheet"?>');
        SL.Add('<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet"');
        SL.Add(' xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">');
        SL.Add(' <Worksheet ss:Name="Tum_Hareketler">');
        SL.Add('  <Table>');

        // --- 1. SÜTUN BAÞLIKLARINI OLUÞTUR ---
        SL.Add('   <Row>');
        for i := 0 to RaporQuery.FieldCount - 1 do
        begin
          SL.Add('    <Cell><Data ss:Type="String">' + RaporQuery.Fields[i].FieldName + '</Data></Cell>');
        end;
        SL.Add('   </Row>');

        // --- 2. VERÝTABANI KAYITLARINI DÖNGÜYLE EKLE ---
        RaporQuery.DisableControls;
        RaporQuery.First;

        while not RaporQuery.Eof do
        begin
          SL.Add('   <Row>');
          for i := 0 to RaporQuery.FieldCount - 1 do
          begin
            SL.Add('    <Cell><Data ss:Type="String">' + RaporQuery.Fields[i].AsString + '</Data></Cell>');
          end;
          SL.Add('   </Row>');
          RaporQuery.Next;
        end;

        RaporQuery.EnableControls;

        // --- ÇALIÞMA KÝTABINI KAPAT ---
        SL.Add('  </Table>');
        SL.Add(' </Worksheet>');
        SL.Add('</Workbook>');

        SL.SaveToFile(DosyaYolu, TEncoding.UTF8);

        ShowMessage('Tüm veriler Excel tablosuna baþarýyla aktarýldý!');

        // Dosyayý oluþturduktan sonra aç
        ShellExecute(0, 'open', PChar(DosyaYolu), nil, nil, 1);

      finally
        SL.Free;
      end;
    end;
  finally
    RaporQuery.Free;
  end;
end;

procedure TForm1.DBGrid1DblClick(Sender: TObject);
begin

  if not (dbgrid1.Columns[0].Field.AsString = '') then
  begin
  Form2.gelenVeri := dbgrid1.Columns[0].Field.AsString;
  form2.ShowModal;
  dbcon.veriGetir();
  end;
end;

procedure TForm1.FormActivate(Sender: TObject);
begin

    dbcon.veriGetir();
end;

procedure TForm1.Ozelkod1Click(Sender: TObject);
begin
  form7.ShowModal;
end;

procedure TForm1.Urunler1Click(Sender: TObject);
begin
     Form6.ShowModal;
end;

end.
