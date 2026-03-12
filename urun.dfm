object Form6: TForm6
  Left = 0
  Top = 0
  Caption = #220'r'#252'n - M'#252#351'teri Takip Uygulamas'#305
  ClientHeight = 301
  ClientWidth = 244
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
    Top = 161
    Width = 244
    Height = 140
    Align = alClient
    DataSource = DataSource1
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
    Width = 244
    Height = 161
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 25
      Width = 51
      Height = 15
      Caption = #220'r'#252'n No: '
    end
    object Label2: TLabel
      Left = 16
      Top = 49
      Width = 47
      Height = 15
      Caption = #220'r'#252'n Ad:'
    end
    object Edit1: TEdit
      Left = 112
      Top = 17
      Width = 121
      Height = 23
      Enabled = False
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 112
      Top = 46
      Width = 121
      Height = 23
      ReadOnly = True
      TabOrder = 1
    end
    object Button1: TButton
      Left = 136
      Top = 83
      Width = 89
      Height = 25
      Caption = 'Yeni '#220'r'#252'n Ekle'
      TabOrder = 2
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 16
      Top = 130
      Width = 75
      Height = 25
      Caption = 'Sil'
      TabOrder = 3
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 129
      Top = 130
      Width = 88
      Height = 25
      Caption = 'Kaydet'
      TabOrder = 4
      OnClick = Button3Click
    end
  end
  object CheckBox1: TCheckBox
    Left = 16
    Top = 87
    Width = 97
    Height = 17
    Caption = 'D'#252'zenle'
    TabOrder = 2
    OnClick = CheckBox1Click
  end
  object DataSource1: TDataSource
    DataSet = dbCon.urunQuery
    Left = 176
    Top = 224
  end
end
