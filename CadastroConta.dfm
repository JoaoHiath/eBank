object frmCadastroConta: TfrmCadastroConta
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Conta'
  ClientHeight = 350
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clMenu
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlOpcoes: TPanel
    Left = 0
    Top = 301
    Width = 400
    Height = 49
    Align = alBottom
    Color = clGhostwhite
    ParentBackground = False
    TabOrder = 0
    ExplicitTop = 293
    ExplicitWidth = 398
    object shpGravar: TShape
      Left = 301
      Top = 11
      Width = 80
      Height = 25
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object shpCancelar: TShape
      Left = 201
      Top = 11
      Width = 80
      Height = 25
      Brush.Color = clMedGray
      Shape = stRoundRect
    end
    object sbtnGravar: TSpeedButton
      Left = 301
      Top = 11
      Width = 80
      Height = 25
      Cursor = crHandPoint
      Caption = 'Gravar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMenu
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = Salvar
    end
    object sbtnCancelar: TSpeedButton
      Left = 201
      Top = 11
      Width = 80
      Height = 25
      Cursor = crHandPoint
      Caption = 'Cancelar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMenu
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = sbtnCancelarClick
    end
  end
  object pnlCadastroConta: TPanel
    Left = 0
    Top = 0
    Width = 400
    Height = 301
    Align = alClient
    Color = clGhostwhite
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 398
    ExplicitHeight = 293
    object lblConta: TLabel
      Left = 1
      Top = 1
      Width = 398
      Height = 50
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alTop
      Alignment = taCenter
      Anchors = []
      Caption = 'Sua conta '#250'nica'
      Color = clBlack
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHotLight
      Font.Height = 50
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Font.Quality = fqAntialiased
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 273
    end
    object lblNomeTitular: TLabel
      AlignWithMargins = True
      Left = 21
      Top = 53
      Width = 375
      Height = 21
      Margins.Left = 20
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alTop
      Caption = 'Nome do titular'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 110
    end
    object lblCpf: TLabel
      AlignWithMargins = True
      Left = 21
      Top = 111
      Width = 375
      Height = 21
      Margins.Left = 20
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alTop
      Caption = 'CPF'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 27
    end
    object lblSenha: TLabel
      AlignWithMargins = True
      Left = 21
      Top = 169
      Width = 375
      Height = 21
      Margins.Left = 20
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alTop
      Caption = 'Senha'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 43
    end
    object lblNumeroConta: TLabel
      AlignWithMargins = True
      Left = 21
      Top = 227
      Width = 375
      Height = 21
      Margins.Left = 20
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alTop
      Caption = 'N'#250'mero da conta'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 121
    end
    object edtNome: TEdit
      AlignWithMargins = True
      Left = 21
      Top = 78
      Width = 358
      Height = 29
      Margins.Left = 20
      Margins.Top = 2
      Margins.Right = 20
      Margins.Bottom = 2
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnExit = removeEspaco
      OnKeyPress = bloqueiaEspaco
      ExplicitWidth = 356
    end
    object edtSenha: TEdit
      AlignWithMargins = True
      Left = 21
      Top = 194
      Width = 178
      Height = 29
      Margins.Left = 20
      Margins.Top = 2
      Margins.Right = 200
      Margins.Bottom = 2
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      ExplicitWidth = 176
    end
    object edtNumeroConta: TEdit
      AlignWithMargins = True
      Left = 21
      Top = 252
      Width = 178
      Height = 29
      Margins.Left = 20
      Margins.Top = 2
      Margins.Right = 200
      Margins.Bottom = 2
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInactiveCaptionText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnKeyPress = soNumeros
      ExplicitWidth = 176
    end
    object medtCpf: TMaskEdit
      AlignWithMargins = True
      Left = 21
      Top = 136
      Width = 118
      Height = 29
      Margins.Left = 20
      Margins.Top = 2
      Margins.Right = 260
      Margins.Bottom = 2
      Align = alTop
      EditMask = '###.###.###-##;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      MaxLength = 14
      ParentFont = False
      TabOrder = 1
      Text = '   .   .   -  '
      OnKeyPress = soNumeros
      ExplicitWidth = 124
    end
  end
end
