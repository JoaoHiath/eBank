object frmMain: TfrmMain
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'eBank'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = Fim
  OnShow = inicio
  TextHeight = 21
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 441
    Align = alClient
    Color = clGhostwhite
    ParentBackground = False
    TabOrder = 0
    object sphSaldo: TShape
      Left = 0
      Top = -46
      Width = 624
      Height = 297
      Brush.Color = clHotLight
      Pen.Mode = pmMask
      Shape = stRoundRect
    end
    object lblSaldo: TLabel
      Left = 1
      Top = 157
      Width = 622
      Height = 86
      Align = alTop
      Alignment = taCenter
      Caption = 'R$0,00'
      Color = clGhostwhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -64
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 207
    end
    object lblSaldoDisponível: TLabel
      Left = 1
      Top = 71
      Width = 622
      Height = 86
      Align = alTop
      Alignment = taCenter
      Caption = 'Saldo dispon'#237'vel'
      Color = clGhostwhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -64
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ExplicitWidth = 466
    end
    object sphSacar: TShape
      Left = 333
      Top = 287
      Width = 250
      Height = 53
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object sphDepositar: TShape
      Left = 51
      Top = 287
      Width = 250
      Height = 53
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object sbtnSacar: TSpeedButton
      Left = 333
      Top = 287
      Width = 250
      Height = 53
      Cursor = crHandPoint
      Caption = 'Sacar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      Layout = blGlyphBottom
      ParentFont = False
      OnClick = Sacar
    end
    object sbtnDepositar: TSpeedButton
      Left = 51
      Top = 287
      Width = 250
      Height = 53
      Cursor = crHandPoint
      Caption = 'Depositar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      Layout = blGlyphBottom
      ParentFont = False
      OnClick = Depositar
    end
    object lblNomeTitular: TLabel
      Left = 81
      Top = 39
      Width = 7
      Height = 32
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -24
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblConta: TLabel
      AlignWithMargins = True
      Left = 7
      Top = 4
      Width = 613
      Height = 32
      Margins.Left = 6
      Align = alTop
      Caption = 'Conta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -24
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ExplicitWidth = 68
    end
    object lblTitular: TLabel
      AlignWithMargins = True
      Left = 7
      Top = 39
      Width = 613
      Height = 32
      Margins.Left = 6
      Margins.Top = 0
      Margins.Bottom = 0
      Align = alTop
      Caption = 'Titular:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -24
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ExplicitWidth = 72
    end
    object lblNumeroConta: TLabel
      Left = 81
      Top = 4
      Width = 7
      Height = 32
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -24
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object sphMinhaconta: TShape
      Left = 51
      Top = 362
      Width = 250
      Height = 53
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object sbtnMinhaConta: TSpeedButton
      Left = 51
      Top = 362
      Width = 250
      Height = 53
      Cursor = crHandPoint
      Caption = 'Minha conta'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      Layout = blGlyphBottom
      ParentFont = False
      OnClick = MinhaConta
    end
    object shpSair: TShape
      Left = 333
      Top = 362
      Width = 250
      Height = 53
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object sbtnSair: TSpeedButton
      Left = 333
      Top = 362
      Width = 250
      Height = 53
      Cursor = crHandPoint
      Caption = 'Sair'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      Layout = blGlyphBottom
      ParentFont = False
      OnClick = Sair
    end
  end
end
