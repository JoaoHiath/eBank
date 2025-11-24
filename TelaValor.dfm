object frmValor: TfrmValor
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Valor'
  ClientHeight = 171
  ClientWidth = 484
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlValor: TPanel
    Left = 0
    Top = 0
    Width = 484
    Height = 171
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 334
    object lblValor: TLabel
      AlignWithMargins = True
      Left = 7
      Top = 1
      Width = 470
      Height = 45
      Margins.Left = 6
      Margins.Top = 0
      Margins.Right = 6
      Margins.Bottom = 0
      Align = alTop
      Caption = 'Valor:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clHotLight
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 88
    end
    object sphDepositarSacar: TShape
      AlignWithMargins = True
      Left = 7
      Top = 114
      Width = 314
      Height = 50
      Margins.Left = 6
      Margins.Top = 15
      Margins.Right = 6
      Margins.Bottom = 15
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object sbtnSacarDepositar: TSpeedButton
      Left = 7
      Top = 114
      Width = 320
      Height = 50
      Cursor = crHandPoint
      Caption = 'Depositar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMenu
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = sbtnSacarDepositarClick
    end
    object Shape1: TShape
      AlignWithMargins = True
      Left = 333
      Top = 114
      Width = 144
      Height = 50
      Margins.Left = 6
      Margins.Top = 15
      Margins.Right = 6
      Margins.Bottom = 15
      Brush.Color = clHighlight
      Shape = stRoundRect
    end
    object SpeedButton1: TSpeedButton
      Left = 333
      Top = 114
      Width = 144
      Height = 50
      Cursor = crHandPoint
      Caption = 'Saldo'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMenu
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = SpeedButton1Click
    end
    object nbxValor: TNumberBox
      AlignWithMargins = True
      Left = 7
      Top = 46
      Width = 470
      Height = 53
      Margins.Left = 6
      Margins.Top = 0
      Margins.Right = 6
      Margins.Bottom = 0
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      Mode = nbmCurrency
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 320
    end
  end
end
