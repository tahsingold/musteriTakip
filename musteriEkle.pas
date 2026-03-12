unit musteriEkle;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Data.DB,
  veriTabani;

type
  TForm3 = class(TForm)
    Edit2: TEdit;
    Edit3: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Button1: TButton;
    DataSource1: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

{$R *.dfm}

procedure TForm3.Button1Click(Sender: TObject);
begin
dbcon.musteriEkle(edit2.Text,edit3.text,DBLookupComboBox1.KeyValue);
form3.Close;
end;

procedure TForm3.FormActivate(Sender: TObject);
begin
        dbcon.ozelKodGetir;
        edit2.Text:='';
        edit3.Text:='';
        DBLookupComboBox1.KeyValue:=0;

end;

end.
