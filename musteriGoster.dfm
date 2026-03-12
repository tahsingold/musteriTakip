object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'M'#252#351'teri - M'#252#351'teri Takip Uygulamas'#305
  ClientHeight = 313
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
  object DBGrid1: TDBGrid
    Left = 0
    Top = 185
    Width = 474
    Height = 128
    Align = alClient
    DataSource = DataSource1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 474
    Height = 185
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 28
      Top = 19
      Width = 65
      Height = 15
      Caption = 'M'#252#351'teri No: '
    end
    object Label2: TLabel
      Left = 28
      Top = 48
      Width = 21
      Height = 15
      Caption = 'Ad: '
    end
    object Label3: TLabel
      Left = 28
      Top = 77
      Width = 38
      Height = 15
      Caption = 'Soyad: '
    end
    object Label4: TLabel
      Left = 28
      Top = 106
      Width = 52
      Height = 15
      Caption = #214'zle kod: '
    end
    object Label5: TLabel
      Left = 187
      Top = 144
      Width = 38
      Height = 17
      Caption = 'Label5'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Edit1: TEdit
      Left = 107
      Top = 16
      Width = 145
      Height = 23
      ReadOnly = True
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 107
      Top = 45
      Width = 145
      Height = 23
      TabOrder = 1
    end
    object Edit3: TEdit
      Left = 107
      Top = 74
      Width = 145
      Height = 23
      TabOrder = 2
    end
    object Button1: TButton
      Left = 376
      Top = 42
      Width = 75
      Height = 25
      Caption = 'Kaydet'
      TabOrder = 3
      OnClick = Button1Click
    end
    object CheckBox1: TCheckBox
      Left = 377
      Top = 19
      Width = 97
      Height = 17
      Caption = 'D'#252'zenle'
      TabOrder = 4
      OnClick = CheckBox1Click
    end
    object Button2: TButton
      Left = 376
      Top = 73
      Width = 75
      Height = 25
      Caption = 'Sil'
      TabOrder = 5
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 377
      Top = 104
      Width = 75
      Height = 25
      Caption = 'Veri Ekle'
      TabOrder = 6
      OnClick = Button3Click
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 107
      Top = 103
      Width = 145
      Height = 23
      KeyField = 'ozelkod_no'
      ListField = 'ozelkod_ad'
      ListSource = DataSource2
      TabOrder = 7
    end
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 28
      Top = 144
      Width = 145
      Height = 23
      KeyField = 'urun_no'
      ListField = 'urun_ad'
      ListSource = DataSource3
      TabOrder = 8
      OnClick = DBLookupComboBox2Click
    end
  end
  object DataSource1: TDataSource
    DataSet = dbCon.girdiCiktiQuery
    Left = 296
    Top = 224
  end
  object DataSource2: TDataSource
    DataSet = dbCon.ozelKodQuery
    Left = 280
    Top = 56
  end
  object DataSource3: TDataSource
    DataSet = dbCon.urunQuery
    Left = 296
    Top = 120
  end
end
