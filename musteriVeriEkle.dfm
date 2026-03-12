object Form4: TForm4
  Left = 0
  Top = 0
  Caption = 'Veri Ekle - M'#252#351'teri Takip Uygulamas'#305
  ClientHeight = 240
  ClientWidth = 255
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  TextHeight = 15
  object Label1: TLabel
    Left = 23
    Top = 43
    Width = 32
    Height = 15
    Caption = #220'r'#252'n: '
  end
  object Label2: TLabel
    Left = 24
    Top = 64
    Width = 31
    Height = 15
    Caption = 'Adet: '
  end
  object Label3: TLabel
    Left = 24
    Top = 90
    Width = 34
    Height = 15
    Caption = #304#351'lem: '
  end
  object Label4: TLabel
    Left = 24
    Top = 113
    Width = 60
    Height = 15
    Caption = 'Tarih & Saat: '
  end
  object Edit1: TEdit
    Left = 84
    Top = 61
    Width = 145
    Height = 23
    TabOrder = 0
  end
  object RadioButton1: TRadioButton
    Left = 84
    Top = 90
    Width = 57
    Height = 17
    Caption = 'Girdi'
    TabOrder = 1
  end
  object RadioButton2: TRadioButton
    Left = 156
    Top = 90
    Width = 73
    Height = 17
    Caption = #199#305'kt'#305
    TabOrder = 2
  end
  object DateTimePicker1: TDateTimePicker
    Left = 32
    Top = 136
    Width = 109
    Height = 25
    Date = 46075.000000000000000000
    Time = 46075.000000000000000000
    TabOrder = 3
  end
  object TimePicker1: TTimePicker
    Left = 163
    Top = 136
    Width = 54
    Height = 25
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    TabOrder = 4
    Time = 46076.884016770830000000
    TimeFormat = 'hh:nn'
  end
  object CheckBox1: TCheckBox
    Left = 84
    Top = 113
    Width = 133
    Height = 17
    Caption = 'G'#252'ncel Tarih & Saat'
    Checked = True
    State = cbChecked
    TabOrder = 5
    OnClick = CheckBox1Click
  end
  object Button1: TButton
    Left = 68
    Top = 167
    Width = 121
    Height = 25
    Caption = 'Ekle'
    TabOrder = 6
    OnClick = Button1Click
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 84
    Top = 32
    Width = 145
    Height = 23
    KeyField = 'urun_no'
    ListField = 'urun_ad'
    ListSource = DataSource1
    TabOrder = 7
  end
  object Button2: TButton
    Left = 154
    Top = 198
    Width = 75
    Height = 25
    Caption = 'G'#252'ncelle'
    TabOrder = 8
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 24
    Top = 198
    Width = 75
    Height = 25
    Caption = 'Sil'
    TabOrder = 9
    OnClick = Button3Click
  end
  object DataSource1: TDataSource
    DataSet = dbCon.urunQuery
    Left = 168
    Top = 8
  end
end
