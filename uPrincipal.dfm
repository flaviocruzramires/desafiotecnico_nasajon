object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Teste Nasajon - Flavio C. Ramirez'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 593
    Height = 102
    Caption = 'Informa'#231#245'es do candidato'
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 29
      Width = 34
      Height = 15
      Caption = 'E-mail'
    end
    object Label2: TLabel
      Left = 280
      Top = 29
      Width = 32
      Height = 15
      Caption = 'Senha'
    end
    object LblObtidoToken: TLabel
      Left = 503
      Top = 53
      Width = 84
      Height = 15
      Caption = 'LblObtidoToken'
      Visible = False
    end
    object edtEmail: TEdit
      Left = 8
      Top = 50
      Width = 241
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object medtSenha: TMaskEdit
      Left = 280
      Top = 50
      Width = 121
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      PasswordChar = '*'
      ReadOnly = True
      TabOrder = 1
      Text = 'medtSenha'
    end
    object BtEfetuarLogin: TButton
      Left = 407
      Top = 49
      Width = 90
      Height = 25
      Caption = 'Efetuar login'
      TabOrder = 2
      OnClick = BtEfetuarLoginClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 116
    Width = 593
    Height = 173
    Caption = 'Selecione um munic'#237'pio'
    TabOrder = 1
    object BtPesquisarIBGE: TButton
      Left = 328
      Top = 17
      Width = 154
      Height = 25
      Caption = 'Pesquisar por'
      TabOrder = 0
      OnClick = BtPesquisarIBGEClick
    end
    object MunicipioInput: TStringGrid
      Left = 2
      Top = 17
      Width = 320
      Height = 154
      Align = alLeft
      ColCount = 3
      TabOrder = 1
      OnSelectCell = MunicipioInputSelectCell
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 295
    Width = 593
    Height = 138
    Caption = 'Resultados'
    TabOrder = 2
    object Button1: TButton
      Left = 456
      Top = 72
      Width = 122
      Height = 25
      Caption = 'Enviar Resultados'
      TabOrder = 0
    end
  end
end
