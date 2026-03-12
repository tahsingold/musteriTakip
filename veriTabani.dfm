object dbCon: TdbCon
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object FDConnection1: TFDConnection
    Params.Strings = (
      'DriverID=SQLite')
    Left = 80
    Top = 64
  end
  object AnasayfaQuery: TFDQuery
    Connection = FDConnection1
    Left = 72
    Top = 136
  end
  object FDCommand1: TFDCommand
    Connection = FDConnection1
    Left = 72
    Top = 304
  end
  object girdiCiktiQuery: TFDQuery
    Connection = FDConnection1
    Left = 160
    Top = 136
  end
  object musteriVeriQuery: TFDQuery
    Connection = FDConnection1
    Left = 248
    Top = 136
  end
  object ozelKodQuery: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'select ozelkod_no,ozelkod_ad from ozelkod')
    Left = 336
    Top = 136
  end
  object urunQuery: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'select urun_no,urun_ad from urun')
    Left = 416
    Top = 136
  end
  object urunBilgiQuery: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'select urun_no,urun_ad from urun')
    Left = 496
    Top = 136
  end
  object ozelkodBilgiQuery: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'select urun_no,urun_ad from urun')
    Left = 568
    Top = 136
  end
  object farkQuery: TFDQuery
    Connection = FDConnection1
    Left = 72
    Top = 208
  end
end
