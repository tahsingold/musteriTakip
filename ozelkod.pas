unit ozelkod;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, veriTabani, Vcl.StdCtrls;

type
  TForm7 = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    Edit1: TEdit;
    Edit2: TEdit;
    label1: TLabel;
    Label2: TLabel;
    CheckBox1: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;

    procedure duzenleme(sender: boolean);
    procedure ozelkodSecilimi(sender:string);


    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
    seciliKod:string;
  public
    { Public declarations }
  end;

var
  Form7: TForm7;

implementation

{$R *.dfm}

procedure TForm7.Button1Click(Sender: TObject);
begin
  seciliKod:='';
  ozelkodSecilimi(seciliKod);
  edit2.ReadOnly:=false;
  button3.Visible:=true;
end;

procedure TForm7.FormActivate(Sender: TObject);
begin
dbCon.ozelKodGetir;
seciliKod:='';
ozelkodSecilimi(seciliKod);
end;

procedure tform7.ozelkodSecilimi(sender:string);
begin
  CheckBox1.Checked:=false;
  duzenleme(CheckBox1.Checked);
  if not (sender='') then
  begin
  CheckBox1.Visible:=true;
  dbCon.ozelKodBilgiGetir(sender);
  edit1.Text:=dbCon.ozelKodNo.ToString;
  edit2.Text:=dbCon.ozelKodAd;
  end else begin
  CheckBox1.Visible:=false;
  edit1.Text:='';
  edit2.Text:='';
  end;


end;
procedure TForm7.Button2Click(Sender: TObject);
begin
dbcon.ozelKodSil(StrToInt(edit1.Text));
dbCon.ozelKodGetir;
seciliKod:='';
ozelkodSecilimi(seciliKod);
end;

procedure TForm7.Button3Click(Sender: TObject);
begin
    if seciliKod='' then
      dbCon.ozelKodEkle(edit2.Text)
    else
      dbCon.ozelKodDuzenle(StrToInt(edit1.Text),edit2.Text);

    dbCon.ozelKodGetir;
    seciliKod:='';
    ozelkodSecilimi(seciliKod);
end;

procedure TForm7.CheckBox1Click(Sender: TObject);
begin
    duzenleme(CheckBox1.Checked);
end;

procedure TForm7.DBGrid1DblClick(Sender: TObject);
begin
   if not (dbgrid1.Columns[0].Field.AsString = '') then
  begin
  seciliKod := dbgrid1.Columns[0].Field.AsString;
  ozelkodSecilimi(seciliKod);
  end;
end;

procedure tform7.duzenleme(sender: boolean);
begin
  if sender then
  begin
     edit2.ReadOnly:=false;
     button2.Visible:=true;
     button3.Visible:=true;
  end
  else
  begin
    edit2.ReadOnly:=true;
    button2.Visible:=false;
    button3.Visible:=false;
    if not (seciliKod='') then
    begin
      dbCon.ozelKodBilgiGetir(seciliKod);
      edit1.Text:=dbCon.ozelKodNo.ToString;
      edit2.Text:=dbCon.ozelKodAd;
    end;
  end;
end;

end.
