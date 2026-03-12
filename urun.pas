unit urun;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids,
  veriTabani;

type
  TForm6 = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    CheckBox1: TCheckBox;
    DataSource1: TDataSource;

    procedure duzenleme(sender: boolean);
    procedure urunSecilimi(sender:string);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);

  private
    { Private declarations }
    seciliUrun:string;
  public
    { Public declarations }
  end;

var
  Form6: TForm6;

implementation

{$R *.dfm}

procedure TForm6.Button1Click(Sender: TObject);
begin
  seciliUrun :='';
  urunSecilimi(seciliUrun);
  edit2.ReadOnly:=false;
  button3.Visible:=true;
end;

procedure TForm6.Button2Click(Sender: TObject);
begin
dbCon.urunSil(StrToInt(edit1.Text));
dbCon.urunGetir;
 seciliUrun :='';
  urunSecilimi(seciliUrun);
end;

procedure TForm6.Button3Click(Sender: TObject);
begin
if seciliUrun='' then
dbCon.urunEkle(edit2.Text)
else
dbCon.urunDuzenle(StrToInt(edit1.Text),edit2.Text);

 dbCon.urunGetir;
 seciliUrun :='';
  urunSecilimi(seciliUrun);

end;

procedure TForm6.CheckBox1Click(Sender: TObject);
begin
     duzenleme(CheckBox1.Checked);
end;

procedure TForm6.DBGrid1DblClick(Sender: TObject);
begin
  if not (dbgrid1.Columns[0].Field.AsString = '') then
  begin
  seciliUrun := dbgrid1.Columns[0].Field.AsString;
  urunSecilimi(seciliUrun);
  end;
end;

procedure TForm6.FormActivate(Sender: TObject);
begin
 dbCon.urunGetir;
 seciliUrun :='';
 urunSecilimi(seciliUrun);

end;


procedure tform6.urunSecilimi(sender:string);
begin
  CheckBox1.Checked:=false;
  duzenleme(CheckBox1.Checked);
  if not (sender='') then
  begin
  CheckBox1.Visible:=true;
  dbCon.urunBilgiGetir(sender);
  edit1.Text:=dbCon.urunNo.ToString;
  edit2.Text:=dbCon.urunAd;
  end else begin
  CheckBox1.Visible:=false;
  edit1.Text:='';
  edit2.Text:='';
  end;

end;

procedure tform6.duzenleme(sender: boolean);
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
    if not (seciliUrun='') then
    begin
      dbCon.urunBilgiGetir(seciliUrun);
      edit1.Text:=dbCon.urunNo.ToString;
      edit2.Text:=dbCon.urunAd;
    end;
  end;
end;

end.
