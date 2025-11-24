unit TelaValor;

interface

uses ContaBancaria, Global,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.NumberBox;

type
  TfrmValor = class(TForm)
    pnlValor: TPanel;
    lblValor: TLabel;
    nbxValor: TNumberBox;
    sphDepositarSacar: TShape;
    sbtnSacarDepositar: TSpeedButton;
    Shape1: TShape;
    SpeedButton1: TSpeedButton;
    procedure sbtnSacarDepositarClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    class procedure exibirSacar(pOwner: TComponent);
    class procedure exibirDepositar(pOwner: TComponent);
  end;

var
  frmValor: TfrmValor;

implementation

{$R *.dfm}

{ TfrmValor }

class procedure TfrmValor.exibirDepositar(pOwner: TComponent);
begin
  var lfrmValor := TfrmValor.Create(pOwner);
  lfrmValor.sbtnSacarDepositar.Caption := 'Depositar';

  try
    if (lfrmValor.ShowModal = mrOk) then
    Conta.Depositar(StrToFloat(lfrmValor.nbxValor.Text));
  finally
    lfrmValor.Free;
  end;

end;

class procedure TfrmValor.exibirSacar(pOwner: TComponent);
begin
  var lfrmValor := TfrmValor.Create(pOwner);
  lfrmValor.sbtnSacarDepositar.Caption := 'Sacar';
  try
    if (lfrmValor.ShowModal = mrOk) then
      Conta.Sacar(StrToFloat(lfrmValor.nbxValor.Text));
  finally
    lfrmValor.Free;
  end;
end;

procedure TfrmValor.sbtnSacarDepositarClick(Sender: TObject);
begin
  if nbxValor.Text = '0,00' then
    begin
      ShowMessage('Informe o valor para fazer a transação');
      nbxValor.SetFocus;
    end
  else
    ModalResult := mrOk;
end;
procedure TfrmValor.SpeedButton1Click(Sender: TObject);
begin
  Conta.ExibirSaldo;
end;

end.
