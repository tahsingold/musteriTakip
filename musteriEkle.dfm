object Form3: TForm3
  Left = 0
  Top = 0
  Caption = 'M'#252#351'teri Ekle - M'#252#351'teri Takip Uygulamas'#305
  ClientHeight = 140
  ClientWidth = 241
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  TextHeight = 15
  object Label2: TLabel
    Left = 12
    Top = 11
    Width = 15
    Height = 15
    Caption = 'Ad'
  end
  object Label3: TLabel
    Left = 12
    Top = 40
    Width = 32
    Height = 15
    Caption = 'Soyad'
  end
  object Label4: TLabel
    Left = 12
    Top = 69
    Width = 46
    Height = 15
    Caption = #214'zle kod'
  end
  object Edit2: TEdit
    Left = 91
    Top = 8
    Width = 145
    Height = 23
    TabOrder = 0
  end
  object Edit3: TEdit
    Left = 91
    Top = 37
    Width = 145
    Height = 23
    TabOrder = 1
  end
  object Button1: TButton
    Left = 8
    Top = 95
    Width = 228
    Height = 37
    Caption = 'Ekle'
    TabOrder = 2
    OnClick = Button1Click
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 91
    Top = 66
    Width = 145
    Height = 23
    KeyField = 'ozelkod_no'
    ListField = 'ozelkod_ad'
    ListSource = DataSource1
    TabOrder = 3
  end
  object DataSource1: TDataSource
    DataSet = dbCon.ozelKodQuery
    Left = 80
    Top = 27
  end
end
