object Form7: TForm7
  Left = 0
  Top = 0
  Caption = #214'zel Kod - M'#252#351'teri Takip Uygulamas'#305
  ClientHeight = 299
  ClientWidth = 248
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
    Width = 248
    Height = 145
    Align = alTop
    TabOrder = 0
    object label1: TLabel
      Left = 24
      Top = 19
      Width = 69
      Height = 15
      Caption = #214'zel Kod No:'
    end
    object Label2: TLabel
      Left = 24
      Top = 48
      Width = 71
      Height = 15
      Caption = #214'zel Kod Ad: '
    end
    object Edit1: TEdit
      Left = 111
      Top = 16
      Width = 121
      Height = 23
      Enabled = False
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 111
      Top = 45
      Width = 121
      Height = 23
      ReadOnly = True
      TabOrder = 1
    end
    object CheckBox1: TCheckBox
      Left = 16
      Top = 82
      Width = 97
      Height = 17
      Caption = 'D'#252'zenle'
      TabOrder = 2
      OnClick = CheckBox1Click
    end
    object Button1: TButton
      Left = 128
      Top = 82
      Width = 104
      Height = 25
      Caption = 'Yeni '#214'zel Kod Ekle'
      TabOrder = 3
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 24
      Top = 114
      Width = 75
      Height = 25
      Caption = 'Sil'
      TabOrder = 4
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 144
      Top = 114
      Width = 88
      Height = 25
      Caption = 'Kaydet'
      TabOrder = 5
      OnClick = Button3Click
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 145
    Width = 248
    Height = 154
    Align = alClient
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
  end
  object DataSource1: TDataSource
    DataSet = dbCon.ozelKodQuery
    Left = 184
    Top = 224
  end
end
