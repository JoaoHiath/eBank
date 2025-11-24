object frmLogin: TfrmLogin
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Login'
  ClientHeight = 300
  ClientWidth = 300
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlLogin: TPanel
    Left = 0
    Top = 0
    Width = 300
    Height = 208
    Align = alClient
    Color = clGhostwhite
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      300
      208)
    object lblCPF: TLabel
      AlignWithMargins = True
      Left = 21
      Top = 53
      Width = 275
      Height = 21
      Margins.Left = 20
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alTop
      Caption = 'CPF'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 51
      ExplicitWidth = 27
    end
    object lblSenha: TLabel
      AlignWithMargins = True
      Left = 21
      Top = 111
      Width = 275
      Height = 21
      Margins.Left = 20
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alTop
      Caption = 'Senha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ExplicitTop = 109
      ExplicitWidth = 43
    end
    object lblLogin: TLabel
      AlignWithMargins = True
      Left = 1
      Top = 1
      Width = 298
      Height = 50
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alTop
      Alignment = taCenter
      Anchors = []
      Caption = 'Login'
      Color = clBlack
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHotLight
      Font.Height = 50
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqAntialiased
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 98
    end
    object shpAcesso: TShape
      Left = 85
      Top = 169
      Width = 130
      Height = 29
      Anchors = []
      Brush.Color = clDodgerblue
      Shape = stRoundRect
    end
    object sbtnAcessar: TSpeedButton
      AlignWithMargins = True
      Left = 81
      Top = 169
      Width = 138
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 80
      Margins.Top = 5
      Margins.Right = 80
      Margins.Bottom = 5
      ParentCustomHint = False
      BiDiMode = bdLeftToRight
      Caption = 'Acessar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Pitch = fpFixed
      Font.Style = []
      Font.Quality = fqClearTypeNatural
      ParentFont = False
      ParentShowHint = False
      ParentBiDiMode = False
      ShowHint = False
      OnClick = LoginClick
    end
    object edtSenha: TEdit
      AlignWithMargins = True
      Left = 21
      Top = 136
      Width = 258
      Height = 29
      Cursor = crIBeam
      Margins.Left = 20
      Margins.Top = 2
      Margins.Right = 20
      Margins.Bottom = 2
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      PasswordChar = #9679
      TabOrder = 1
    end
    object medtCpf: TMaskEdit
      AlignWithMargins = True
      Left = 21
      Top = 78
      Width = 258
      Height = 29
      Cursor = crIBeam
      Margins.Left = 20
      Margins.Top = 2
      Margins.Right = 20
      Margins.Bottom = 2
      Align = alTop
      EditMask = '###.###.###-##;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      MaxLength = 14
      ParentFont = False
      TabOrder = 0
      Text = '   .   .   -  '
      OnKeyPress = soNumeros
    end
  end
  object pnlSemConta: TPanel
    Left = 0
    Top = 208
    Width = 300
    Height = 92
    Align = alBottom
    Color = clGhostwhite
    ParentBackground = False
    TabOrder = 1
    DesignSize = (
      300
      92)
    object lblSemConta: TLabel
      Left = 1
      Top = 1
      Width = 298
      Height = 21
      Margins.Top = 1
      Margins.Bottom = 1
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'Ainda n'#227'o tem uma conta?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = -2
      ExplicitTop = 0
    end
    object lblSemConta2: TLabel
      Left = 1
      Top = 22
      Width = 298
      Height = 21
      Margins.Top = 1
      Margins.Bottom = 1
      Align = alTop
      Alignment = taCenter
      AutoSize = False
      Caption = 'Clique aqui e crie sua conta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 0
      ExplicitTop = 44
      ExplicitWidth = 292
    end
    object shpCriarConta: TShape
      Left = 85
      Top = 53
      Width = 130
      Height = 29
      Anchors = []
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object sbtnCriarConta: TSpeedButton
      Left = 85
      Top = 53
      Width = 130
      Height = 29
      Cursor = crHandPoint
      Anchors = []
      BiDiMode = bdLeftToRight
      Caption = 'Criar conta'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMenu
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Pitch = fpFixed
      Font.Style = []
      Font.Quality = fqClearTypeNatural
      ParentFont = False
      ParentBiDiMode = False
      OnClick = sbtnCriarContaClick
    end
  end
end
