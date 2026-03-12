unit musteriGoster;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids,
  musteriVeriEkle,veriTabani, Vcl.DBCtrls;

type
  TForm2 = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Button1: TButton;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Edit2: TEdit;
    Edit3: TEdit;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    Button2: TButton;
    Button3: TButton;
    DataSource2: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DataSource3: TDataSource;
    Label5: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure duzenlemeModu(sender: Boolean);
    procedure veriCek();
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBLookupComboBox2Click(Sender: TObject);
  private
    { Private declarations }
    seciliUrunNo:Int32;
  public
    { Public declarations }
    gelenVeri : String;
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure tform2.veriCek();
begin
  dbcon.ozelKodGetir;
  dbcon.musteriVeriGetir(gelenVeri);
  edit1.Text:=dbcon.musteriNo;
  edit2.Text:=dbcon.musteriad;
  edit3.Text:=dbcon.musteriSoyad;
  DBLookupComboBox1.KeyValue:=dbcon.musteriOzelkodNo;

end;

procedure tform2.duzenlemeModu(sender: Boolean);
begin
  if sender then
  begin
    edit2.Enabled:=true;
    edit3.Enabled:=true;
    DBLookupComboBox1.Enabled:=true;
    button1.Visible:=true;
    button2.Visible:=true;
  end
  else begin
    veriCek();
    edit2.Enabled:=false;
    edit3.Enabled:=false;
    DBLookupComboBox1.Enabled:=false;
    button1.Visible:=false;
    button2.Visible:=false;
  end
end;


procedure TForm2.Button1Click(Sender: TObject);
begin
dbcon.musteriDuzenle(gelenVeri,edit2.Text,edit3.Text,DBLookupComboBox1.KeyValue);
CheckBox1.Checked:=false;
end;

procedure TForm2.Button2Click(Sender: TObject);
begin
  dbcon.musteriSil(gelenVeri);
  Form2.Close;
end;

procedure TForm2.Button3Click(Sender: TObject);
begin
Form4.gelenVeri:='';
form4.ShowModal;
dbcon.girdiCiktiVeriGetir(gelenVeri);
end;

procedure TForm2.CheckBox1Click(Sender: TObject);
begin
  duzenlemeModu(CheckBox1.Checked);
end;


procedure TForm2.DBGrid1DblClick(Sender: TObject);
begin
Form4.gelenVeri:='';
if not (dbgrid1.Columns[0].Field.AsString = '') then
begin
  Form4.gelenVeri:= dbgrid1.Columns[0].Field.AsString;
  form4.ShowModal;
  dbcon.girdiCiktiVeriGetir(gelenVeri);

end;

end;

procedure TForm2.DBLookupComboBox2Click(Sender: TObject);
begin
      seciliUrunNo:= DBLookupComboBox2.KeyValue;
      dbCon.urunFarkHesapla(gelenveri,seciliUrunNo.ToString);
      Label5.Caption:='Fark: '+ dbcon.urunFark.ToString;
end;

procedure TForm2.FormActivate(Sender: TObject);
begin
      dbCon.urunGetir;
      dbcon.girdiCiktiVeriGetir(gelenVeri);
      CheckBox1.Checked:=false;
      edit1.Enabled:=false;
      Label5.Caption:='';

      veriCek();

      dbcon.girdiCiktiVeriGetir(gelenVeri);

      duzenlemeModu(CheckBox1.Checked);

end;

end.
