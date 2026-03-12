unit veriTabani;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat;

type
  TdbCon = class(TDataModule)
    FDConnection1: TFDConnection;
    AnasayfaQuery: TFDQuery;
    FDCommand1: TFDCommand;
    girdiCiktiQuery: TFDQuery;
    musteriVeriQuery: TFDQuery;
    ozelKodQuery: TFDQuery;
    urunQuery: TFDQuery;
    urunBilgiQuery: TFDQuery;
    ozelkodBilgiQuery: TFDQuery;
    farkQuery: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);


  private
    { Private declarations }
  public
    { Public declarations }
    // özelkod ekle düzenle sil
    procedure ozelKodEkle(pOzelKodAd:string);
    procedure ozelKodDuzenle(pOzelKodNo: Integer; pOzelKodAd:string);
    procedure ozelKodSil(pOzelKodNo: Integer);

    // girdi çýktý ekle düzenle sil
    procedure girdiCiktiEkle(pMusteriNo, pUrunNo, pAdet: Integer; pIslem: string; pTarih: TDateTime);
    procedure girdiCiktiDuzenle(kayit_no: String; pUrunNo, pAdet: Integer; pIslem: string; pTarih: TDateTime);
    procedure girdiCiktiSil(kayit_no: String);

    // ürün ekle düzenle sil
    procedure urunEkle(pUrunAd: string);
    procedure urunDuzenle(pUrunNo: Integer; pUrunAd: string);
    procedure urunSil(pUrunNo: Integer);

    // müþteri ekle düzenle sil
    procedure musteriEkle(Ad, Soyad: string; OzelKodNo: Integer);
    procedure musteriDuzenle(MusteriNo: string; Ad, Soyad: string; OzelKodNo: Integer);
    procedure musteriSil(musteri_No:string);

    procedure veriGetir(search: string='');

    procedure girdiCiktiVeriGetir(musteri_No:string);

    procedure musteriVeriGetir(musteri_No:string);
    procedure urunVeriGetir(kayit_no: string);

    procedure ozelKodGetir();
    procedure urunGetir();
    procedure urunBilgiGetir(sender: string);
    procedure ozelKodBilgiGetir(sender: string);

    procedure urunFarkHesapla(pMusteriNo, pUrunNo: string);



    var
      musteriNo: string;
      musteriAd: string;
      musteriSoyad: string;
      musteriOzelkodNo: Int32;

      urunNo:Int32;
      urunAd:string;
      urunAdet:Int32;
      urunIslem:string;
      urunTarih:TDateTime;

      ozelkodNo:Int32;
      ozelkodAd:string;

      urunFark: Int32;

  end;

var
  dbCon: TdbCon;
  klasorYolu:string;
  veritabaniYeniMi:boolean;




implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

// --- ÖZEL KOD ÝÞLEMLERÝ ---

procedure TdbCon.ozelKodEkle(pOzelKodAd:string);
begin
  FDCommand1.CommandText.Text := 'INSERT INTO ozelkod (ozelkod_ad) VALUES (:p1)';
  FDCommand1.Params.ParamByName('p1').AsString := pOzelKodAd;
  FDCommand1.Execute;
end;

procedure TdbCon.ozelKodDuzenle(pOzelKodNo: Integer; pOzelKodAd:string);
begin
  FDCommand1.CommandText.Text := 'UPDATE ozelkod SET ozelkod_ad = :p1 WHERE ozelkod_no = :pID';
  FDCommand1.Params.ParamByName('p1').AsString := pOzelKodAd;
  FDCommand1.Params.ParamByName('pID').AsInteger := pOzelKodNo;
  FDCommand1.Execute;
end;

procedure TdbCon.ozelKodSil(pOzelKodNo: Integer);
begin
  FDCommand1.CommandText.Text := 'DELETE FROM ozelkod WHERE ozelkod_no = :pID';
  FDCommand1.Params.ParamByName('pID').AsInteger := pOzelKodNo;
  FDCommand1.Execute;
end;

// --- ÜRÜN ÝÞLEMLERÝ ---

procedure TdbCon.urunEkle(pUrunAd: string);
begin
  FDCommand1.CommandText.Text := 'INSERT INTO urun (urun_ad) VALUES (:p1)';
  FDCommand1.Params.ParamByName('p1').AsString := pUrunAd;
  FDCommand1.Execute;
end;

procedure TdbCon.urunDuzenle(pUrunNo: Integer; pUrunAd: string);
begin
  FDCommand1.CommandText.Text := 'UPDATE urun SET urun_ad = :p1 WHERE urun_no = :pID';
  FDCommand1.Params.ParamByName('p1').AsString := pUrunAd;
  FDCommand1.Params.ParamByName('pID').AsInteger := pUrunNo;
  FDCommand1.Execute;
end;

procedure TdbCon.urunSil(pUrunNo: Integer);
begin
  FDCommand1.CommandText.Text := 'DELETE FROM urun WHERE urun_no = :pID';
  FDCommand1.Params.ParamByName('pID').AsInteger := pUrunNo;
  FDCommand1.Execute;
end;

// --- GÝRDÝ-ÇIKTI ÝÞLEMLERÝ ---

procedure TdbCon.girdiCiktiEkle(pMusteriNo, pUrunNo, pAdet: Integer; pIslem: string; pTarih: TDateTime);
begin
  FDCommand1.CommandText.Text := 'INSERT INTO girdiCikti (musteri_no, urun_no, adet, islem, tarih) VALUES (:p1, :p2, :p3, :p4, :p5)';
  FDCommand1.Params.ParamByName('p1').AsInteger := pMusteriNo;
  FDCommand1.Params.ParamByName('p2').AsInteger := pUrunNo;
  FDCommand1.Params.ParamByName('p3').AsInteger := pAdet;
  FDCommand1.Params.ParamByName('p4').AsString := pIslem;
  FDCommand1.Params.ParamByName('p5').AsDateTime := pTarih;
  FDCommand1.Execute;
end;

procedure TdbCon.DataModuleCreate(Sender: TObject);
begin
  // 1. Baðlantýyý kapat
  FDConnection1.Connected := False;

  // 2. Klasör yolunu belirle
  klasorYolu := ExtractFilePath(ParamStr(0)) + 'veritabani.db';

  // 3. Dosya gerçekten var mý kontrol et (Eðer yoksa True döner)
  veritabaniYeniMi := not FileExists(klasorYolu);

  // 4. Baðlantý yolunu ata ve baðlan (Dosya yoksa SQLite burada boþ dosyayý oluþturur)
  FDConnection1.Params.Database := klasorYolu;
  FDConnection1.Connected := True;

  // 5. EÐER DOSYA YENÝ OLUÞTURULDUYSA ÝÇÝNE TABLOLARI ÝNÞA ET!
  if veritabaniYeniMi then
  begin
    // Adým 1: Baðýmsýz Tablolarý Kur (Özel Kod ve Ürün)
    FDConnection1.ExecSQL(
      'CREATE TABLE "ozelkod" (' +
      '"ozelkod_no" INTEGER, ' +
      '"ozelkod_ad" varchar(20), ' +
      '"ozelkod_aciklama" varchar(20), ' +
      'PRIMARY KEY("ozelkod_no" AUTOINCREMENT) ' +
      ');'
    );

    FDConnection1.ExecSQL(
      'CREATE TABLE "urun" (' +
      '"urun_no" INTEGER, ' +
      '"urun_ad" varchar(20), ' +
      'PRIMARY KEY("urun_no" AUTOINCREMENT) ' +
      ');'
    );

    // Adým 2: Özel Koda Baðýmlý Olan Müþteri Tablosunu Kur
    FDConnection1.ExecSQL(
      'CREATE TABLE "musteri" (' +
      '"musteri_no" INTEGER, ' +
      '"musteri_ad" varchar(20), ' +
      '"musteri_soyad" varchar(20), ' +
      '"ozelkod_no" INTEGER, ' +
      'PRIMARY KEY("musteri_no" AUTOINCREMENT), ' +
      'FOREIGN KEY("ozelkod_no") REFERENCES "ozelkod"("ozelkod_no") ' +
      ');'
    );

    // Adým 3: En Baðýmlý Tabloyu (Girdi/Çýktý) Kur
    // DÝKKAT: datetime() fonksiyonu içindeki týrnaklar Delphi uyumlu hale getirildi.
    FDConnection1.ExecSQL(
      'CREATE TABLE "girdiCikti" (' +
      '"kayit_no" INTEGER, ' +
      '"musteri_no" INTEGER, ' +
      '"urun_no" INTEGER, ' +
      '"adet" INTEGER, ' +
      '"islem" varchar(10), ' +
      '"tarih" DATETIME DEFAULT (datetime(''now'', ''localtime'')), ' +
      'PRIMARY KEY("kayit_no" AUTOINCREMENT), ' +
      'FOREIGN KEY("musteri_no") REFERENCES "musteri"("musteri_no"), ' +
      'FOREIGN KEY("urun_no") REFERENCES "urun"("urun_no") ' +
      ');'
    );

    // Kullanýcýya bilgi ver (Ýsteðe baðlý)
  end;
end;

procedure TdbCon.girdiCiktiDuzenle(kayit_no: String; pUrunNo, pAdet: Integer; pIslem: string; pTarih: TDateTime);
begin
  FDCommand1.CommandText.Text := 'UPDATE girdiCikti SET urun_no = :p1, adet = :p2, islem = :p3, tarih = :p4 WHERE kayit_no = :pID';
  FDCommand1.Params.ParamByName('p1').AsInteger := pUrunNo;
  FDCommand1.Params.ParamByName('p2').AsInteger := pAdet;
  FDCommand1.Params.ParamByName('p3').AsString := pIslem;
  FDCommand1.Params.ParamByName('p4').AsDateTime := pTarih;
  FDCommand1.Params.ParamByName('pID').asString := kayit_no;
  FDCommand1.Execute;
end;

procedure TdbCon.girdiCiktiSil(kayit_no: String);
begin
  FDCommand1.CommandText.Text := 'DELETE FROM girdiCikti WHERE kayit_no = :pID';
  FDCommand1.Params.ParamByName('pID').AsString := kayit_no;
  FDCommand1.Execute;
end;

// --- MÜÞTERÝ ÝÞLEMLERÝ ---

procedure TdbCon.musteriEkle(Ad, Soyad: string; OzelKodNo: Integer);
begin
  FDCommand1.CommandText.Text := 'INSERT INTO musteri (musteri_ad, musteri_soyad, ozelkod_no) VALUES (:pAd, :pSoyad, :pOzelKod)';
  FDCommand1.Params.ParamByName('pAd').AsString := Ad;
  FDCommand1.Params.ParamByName('pSoyad').AsString := Soyad;
  FDCommand1.Params.ParamByName('pOzelKod').AsInteger := OzelKodNo;
  FDCommand1.Execute;
end;

procedure TdbCon.musteriDuzenle(MusteriNo: string; Ad, Soyad: string; OzelKodNo: Integer);
begin
  FDCommand1.CommandText.Text := 'UPDATE musteri SET musteri_ad = :pAd, musteri_soyad = :pSoyad, ozelkod_no = :pOzelKod WHERE musteri_no = :pNo';
  FDCommand1.Params.ParamByName('pAd').AsString := Ad;
  FDCommand1.Params.ParamByName('pSoyad').AsString := Soyad;
  FDCommand1.Params.ParamByName('pOzelKod').AsInteger := OzelKodNo;
  // Not: Dýþarýdan MusteriNo string geldiði için AsString ile parametreye gönderiyoruz.
  FDCommand1.Params.ParamByName('pNo').AsString := MusteriNo;
  FDCommand1.Execute;
end;

procedure TdbCon.musteriSil(musteri_No:string);
begin
 FDCommand1.CommandText.Text := 'DELETE FROM musteri WHERE musteri_no = :pNo';
  FDCommand1.Params.ParamByName('pNo').AsString := musteri_No;
  FDCommand1.Execute;
end;

procedure TdbCon.veriGetir(search: string='');
begin
  AnasayfaQuery.close;
  AnasayfaQuery.SQL.Text :=
    'SELECT musteri_no, musteri_ad, musteri_soyad, ozelkod_ad ' +
    'FROM musteri LEFT JOIN ozelkod ON musteri.ozelkod_no = ozelkod.ozelkod_no ' +
    'WHERE musteri_no LIKE :p1 OR (musteri_ad || " " || musteri_soyad) LIKE :p2 OR ozelkod_ad LIKE :p3';

  AnasayfaQuery.ParamByName('p1').AsString := '%' + search + '%';
  AnasayfaQuery.ParamByName('p2').AsString := '%' + search + '%';
  AnasayfaQuery.ParamByName('p3').AsString := '%' + search + '%';
  AnasayfaQuery.open;
end;

procedure tdbCon.girdiCiktiVeriGetir(musteri_No:string);
begin
    girdiCiktiQuery.close;
    girdiCiktiQuery.SQL.Text:='select kayit_no,urun_ad,adet,islem,tarih from girdiCikti left join musteri on musteri.musteri_no=girdiCikti.musteri_no left join urun on urun.urun_no=girdiCikti.urun_no where girdiCikti.musteri_no like :p1 order by tarih desc';
    girdiCiktiQuery.ParamByName('p1').AsString := musteri_No;
    girdiCiktiQuery.Open;

end;

procedure TdbCon.musteriVeriGetir(musteri_No:string);
begin
  musteriVeriQuery.Close;
  musteriVeriQuery.SQL.Text := 'select * from musteri where musteri_no like :p1';
  musteriVeriQuery.ParamByName('p1').AsString := musteri_No;
  musteriVeriQuery.Open;

  musteriNo:=musteri_No;
  musteriAd:=musteriVeriQuery.FieldByName('musteri_ad').AsString;
  musteriSoyad:=musteriVeriQuery.FieldByName('musteri_soyad').AsString;
  musteriOzelkodNo:=musteriVeriQuery.FieldByName('ozelkod_no').AsInteger;

end;

procedure TdbCon.urunVeriGetir(kayit_no: string);
begin
  // girdiCiktiQuery'i bu tekil iþlemi çekmek için kullanýyoruz
  girdiCiktiQuery.Close;
  girdiCiktiQuery.SQL.Text := 'SELECT * FROM girdiCikti WHERE kayit_no = :p1';
  girdiCiktiQuery.ParamByName('p1').AsString := kayit_no;
  girdiCiktiQuery.Open;

  // Eðer veritabanýnda böyle bir kayýt bulunduysa deðiþkenleri doldur (Hata almamak için güvenli yöntem)
  if not girdiCiktiQuery.IsEmpty then
  begin
    urunNo    := girdiCiktiQuery.FieldByName('urun_no').AsInteger;
    urunAdet  := girdiCiktiQuery.FieldByName('adet').AsInteger;
    urunIslem := girdiCiktiQuery.FieldByName('islem').AsString;
    urunTarih := girdiCiktiQuery.FieldByName('tarih').AsDateTime;
  end;
end;

procedure tdbcon.ozelKodGetir();
begin
  ozelKodQuery.Close;
  ozelKodQuery.SQL.Text:='select ozelkod_no,ozelkod_ad from ozelkod';
  ozelKodQuery.Open;
end;

procedure tdbcon.urunGetir();
begin
     urunQuery.Close;
     urunQuery.SQL.Text:='select urun_no,urun_ad from urun';
     urunQuery.Open();
end;
procedure tdbcon.urunBilgiGetir(sender: string);
begin
    urunBilgiQuery.Close;
    urunBilgiQuery.SQL.Text:='select urun_no,urun_ad from urun where urun_no = :p1';
    urunBilgiQuery.ParamByName('p1').AsString:= sender;
    urunBilgiQuery.Open();
    urunNo:= urunBilgiQuery.FieldByName('urun_no').AsInteger;
    urunAd:= urunBilgiQuery.FieldByName('urun_ad').AsString;
end;

procedure TdbCon.ozelKodBilgiGetir(sender: string);
begin
  ozelkodBilgiQuery.Close;
  ozelkodBilgiQuery.SQL.Text := 'SELECT ozelkod_no, ozelkod_ad FROM ozelkod WHERE ozelkod_no = :p1';
  ozelkodBilgiQuery.ParamByName('p1').AsString := sender;
  ozelkodBilgiQuery.Open();


  ozelKodNo       := ozelkodBilgiQuery.FieldByName('ozelkod_no').AsInteger;
  ozelKodAd       := ozelkodBilgiQuery.FieldByName('ozelkod_ad').AsString;

end;

 procedure TdbCon.urunFarkHesapla(pMusteriNo, pUrunNo: string);
begin
  farkQuery.Close;
  // SQL'e diyoruz ki: Ýþlem "Girdi" ise topla, "Çýktý" ise çýkar ve adýný "NetFark" yap.
  // COALESCE komutu, eðer müþteri o üründen hiç almamýþsa (NULL dönerse) sonucu sýfýr (0) yapar.
  farkQuery.SQL.Text :=
    'SELECT ' +
    '  COALESCE(SUM(CASE WHEN islem = ''Girdi'' THEN adet ELSE 0 END), 0) - ' +
    '  COALESCE(SUM(CASE WHEN islem = ''Çýktý'' THEN adet ELSE 0 END), 0) AS NetFark ' +
    'FROM girdiCikti ' +
    'WHERE musteri_no = :pMusteri AND urun_no = :pUrun';

  // Parametreleri gönderiyoruz
  farkQuery.ParamByName('pMusteri').AsString := pMusteriNo;
  farkQuery.ParamByName('pUrun').AsString := pUrunNo;
  farkQuery.Open;

  // Çýkan sonucu public deðiþkenimize aktarýyoruz
  urunFark := farkQuery.FieldByName('NetFark').AsInteger;
end;






end.
