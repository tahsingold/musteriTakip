object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'M'#252#351'teri Takip Uygulamas'#305
  ClientHeight = 441
  ClientWidth = 474
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 474
    Height = 51
    Align = alTop
    TabOrder = 0
    object Button1: TButton
      Left = 223
      Top = 13
      Width = 75
      Height = 25
      Caption = 'Ara'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Edit1: TEdit
      Left = 8
      Top = 14
      Width = 209
      Height = 23
      TabOrder = 1
    end
    object Button2: TButton
      Left = 418
      Top = 1
      Width = 55
      Height = 49
      Align = alRight
      Caption = 'Tercihler'
      PopupMenu = PopupMenu1
      TabOrder = 2
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 319
      Top = 13
      Width = 75
      Height = 25
      Caption = 'M'#252#351'teri Ekle'
      TabOrder = 3
      OnClick = Button3Click
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 51
    Width = 474
    Height = 390
    Align = alClient
    Color = clBtnFace
    DataSource = DataSource1
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
  end
  object DataSource1: TDataSource
    DataSet = dbCon.AnasayfaQuery
    Left = 400
    Top = 272
  end
  object PopupMenu1: TPopupMenu
    Left = 392
    Top = 184
    object Urunler1: TMenuItem
      Caption = #220'r'#252'n '
      OnClick = Urunler1Click
    end
    object Ozelkod1: TMenuItem
      Caption = #214'zel Kod'
      OnClick = Ozelkod1Click
    end
    object DarAktar1: TMenuItem
      Caption = 'D'#305#351'ar'#305' Aktar'
      OnClick = DarAktar1Click
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 320
    Top = 272
  end
end
