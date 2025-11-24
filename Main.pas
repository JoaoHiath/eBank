unit Main;

interface

uses TelaValor, ContaBancaria, Global, CadastroConta,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.NumberBox;

type
  TfrmMain = class(TForm)
    pnlMain: TPanel;
    sphSaldo: TShape;
    lblSaldo: TLabel;
    lblSaldoDisponível: TLabel;
    sphSacar: TShape;
    sphDepositar: TShape;
    sbtnSacar: TSpeedButton;
    sbtnDepositar: TSpeedButton;
    lblNomeTitular: TLabel;
    lblConta: TLabel;
    lblTitular: TLabel;
    lblNumeroConta: TLabel;
    sphMinhaconta: TShape;
    sbtnMinhaConta: TSpeedButton;
    shpSair: TShape;
    sbtnSair: TSpeedButton;
    procedure inicio(Sender: TObject);
    procedure Fim(Sender: TObject; var Action: TCloseAction);
    procedure Sacar(Sender: TObject);
    procedure Depositar(Sender: TObject);
    procedure MinhaConta(Sender: TObject);
    procedure Sair(Sender: TObject);
  private
    { Private declarations }
    FLoginForm: Tform;
  public
    { Public declarations }
    property LoginForm: Tform read FLoginForm write FLoginForm;
    class procedure Exibir;
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

{ TfrmMain }

class procedure TfrmMain.Exibir;
begin
    frmMain:= TfrmMain.Create(nil);
    frmMain.Show;
end;

procedure TfrmMain.Fim(Sender: TObject; var Action: TCloseAction);
begin
  Application.Terminate;
end;

procedure TfrmMain.inicio(Sender: TObject);
begin
  lblNumeroConta.Caption := Conta.getNumeroConta;
  lblNomeTitular.Caption := Conta.getNomeTitular;
  lblSaldo.Caption := Conta.getSaldo;
end;

procedure TfrmMain.Depositar(Sender: TObject);
begin
   TfrmValor.exibirDepositar(self);
   lblSaldo.Caption := Conta.getSaldo;
end;

procedure TfrmMain.MinhaConta(Sender: TObject);
begin
  TfrmCadastroConta.Editar(self);
  lblNumeroConta.Caption := Conta.getNumeroConta;
  lblNomeTitular.Caption := Conta.getNomeTitular;
end;

procedure TfrmMain.Sacar(Sender: TObject);
begin
  TfrmValor.exibirSacar(self);
  lblSaldo.Caption := Conta.getSaldo;
end;

procedure TfrmMain.Sair(Sender: TObject);
begin
  FLoginForm.Visible := True;
  frmMain.Free;
end;

end.
