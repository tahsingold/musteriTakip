unit musteriVeriEkle;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.WinXPickers,
  Vcl.ComCtrls, Vcl.DBCtrls, veriTabani,  Data.DB;

type
  TForm4 = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Label2: TLabel;
    Label3: TLabel;
    DateTimePicker1: TDateTimePicker;
    TimePicker1: TTimePicker;
    Label4: TLabel;
    CheckBox1: TCheckBox;
    Button1: TButton;
    DBLookupComboBox1: TDBLookupComboBox;
    Button2: TButton;
    Button3: TButton;
    DataSource1: TDataSource;
    procedure FormActivate(Sender: TObject);
    procedure tarihEdit(sender: Boolean);
    procedure CheckBox1Click(Sender: TObject);
    procedure duzenlemeModu(sender:Boolean);
    procedure Button1Click(Sender: TObject);
    procedure veriCek();
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    gelenVeri:string;
  end;

var
  Form4: TForm4;

implementation
      uses musteriGoster;
{$R *.dfm}

procedure TForm4.veriCek();
begin
  if not(gelenveri='') then
  begin
  dbCon.urunVeriGetir(gelenveri);
  DBLookupComboBox1.KeyValue := dbCon.urunNo;
  Edit1.Text                 := IntToStr(dbCon.urunAdet);
  if dbCon.urunIslem = 'Girdi' then
    RadioButton1.Checked := True
  else
    RadioButton2.Checked := True;
  DateTimePicker1.Date := dbCon.urunTarih;
  TimePicker1.Time     := dbCon.urunTarih;
  end else begin

  DBLookupComboBox1.KeyValue := 0;
  Edit1.Text                 := '';

    RadioButton1.Checked := false;

    RadioButton2.Checked := false;
  DateTimePicker1.Date := Now;
  TimePicker1.Time     := Now;

  end;

end;

procedure tform4.duzenlemeModu(sender:Boolean);
begin
     if sender then
     begin
      CheckBox1.Checked:=false;
      button1.Visible:=false;
      button2.Visible:=true;
      button3.Visible:=true;

     end
     else
     begin
      button1.Visible:=true;
      button2.Visible:=false;
      button3.Visible:=false;
     end;
end;

procedure tform4.tarihEdit(sender: Boolean);
begin
  if sender then
  begin
    DateTimePicker1.Visible:=false;
    TimePicker1.Visible:=false;
  end
  else
  begin
     DateTimePicker1.Visible:=true;
    TimePicker1.Visible:=true;
  end;
end;

procedure TForm4.Button1Click(Sender: TObject);
var
  GelenMusteriID, SeciliUrunID, GirilenAdet: Integer;
  IslemTipi: string;
  KayitTarihi: TDateTime;
begin


  // --- VERÝLERÝ ALMA ---
  SeciliUrunID := DBLookupComboBox1.KeyValue;
  GirilenAdet := StrToIntDef(Edit1.Text, 0);

  if RadioButton1.Checked then IslemTipi := 'Girdi'
  else IslemTipi := 'Çýktý';

  // --- OPSÝYONEL TARÝH/SAAT MANTIÐI ---
  if CheckBox1.Checked then
    KayitTarihi := Now // Kutu iþaretliyse tam þu anki saniyeyi al
  else
    // Kutu iþaretli deðilse kullanýcýnýn seçtiði tarih ve saati birleþtir
    KayitTarihi := Trunc(DateTimePicker1.Date) + Frac(TimePicker1.Time);

  GelenMusteriID := StrToIntDef(form2.gelenveri, 0);

  // --- VERÝTABANINA KAYDET ---
  dbCon.girdiCiktiEkle(GelenMusteriID, SeciliUrunID, GirilenAdet, IslemTipi, KayitTarihi);

  Form4.Close; // Ýþlem bitince formu kapat

end;

procedure TForm4.Button2Click(Sender: TObject);
var
  SeciliUrunID, GirilenAdet: Integer;
  IslemTipi: string;
  KayitTarihi: TDateTime;
begin

  SeciliUrunID := DBLookupComboBox1.KeyValue;
  GirilenAdet := StrToIntDef(Edit1.Text, 0);

  if RadioButton1.Checked then IslemTipi := 'Girdi'
  else IslemTipi := 'Çýktý';

  // --- OPSÝYONEL TARÝH/SAAT MANTIÐI ---
  if CheckBox1.Checked then
    KayitTarihi := Now
  else
    KayitTarihi := Trunc(DateTimePicker1.Date) + Frac(TimePicker1.Time);

  // --- VERÝTABANINDA GÜNCELLE ---
  dbCon.girdiCiktiDuzenle(gelenVeri, SeciliUrunID, GirilenAdet, IslemTipi, KayitTarihi);

  Form4.Close;
end;

procedure TForm4.Button3Click(Sender: TObject);
begin
    // Veritabanýndan sil
    dbCon.girdiCiktiSil(gelenveri);

    Form4.Close;
end;

procedure TForm4.CheckBox1Click(Sender: TObject);
begin
   tarihEdit(CheckBox1.Checked);
end;

procedure TForm4.FormActivate(Sender: TObject);
begin
    dbcon.urunGetir;
    CheckBox1.Checked:=true;
    tarihEdit(CheckBox1.Checked);
    vericek;
    if gelenveri='' then
    duzenlemeModu(false)
    else begin
    duzenlemeModu(true);

    end;

end;

end.
