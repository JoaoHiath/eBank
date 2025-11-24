unit Access;

interface

uses ValidaTexto, Main, Global, CadastroConta, ContaBancaria,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Mask;

type
  TfrmLogin = class(TForm)
    pnlLogin: TPanel;
    pnlSemConta: TPanel;
    edtSenha: TEdit;
    lblCPF: TLabel;
    lblSenha: TLabel;
    lblLogin: TLabel;
    shpAcesso: TShape;
    sbtnAcessar: TSpeedButton;
    lblSemConta: TLabel;
    lblSemConta2: TLabel;
    shpCriarConta: TShape;
    sbtnCriarConta: TSpeedButton;
    medtCpf: TMaskEdit;
    procedure sbtnCriarContaClick(Sender: TObject);
    procedure LoginClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure soNumeros(Sender: TObject; var key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

procedure TfrmLogin.Button1Click(Sender: TObject);
begin
   ShowMessage(Conta.getSenha)
end;


procedure TfrmLogin.FormShow(Sender: TObject);
begin
  medtCpf.Clear;
  edtSenha.Clear;
end;

procedure TfrmLogin.LoginClick(Sender: TObject);
begin
  try
      if (medtCpf.Text = Conta.getCpf) and (edtSenha.Text = Conta.getSenha) then
    begin
      TfrmMain.Exibir;
      frmMain.LoginForm := Self;
      frmLogin.visible:=false;
    end
      else
      ShowMessage('Acesso negado, verifique as credenciais informadas')
  Except
    ShowMessage('Acesso negado, antes de acessar é necessário criar uma conta');
  end;
end;

procedure TfrmLogin.sbtnCriarContaClick(Sender: TObject);
begin
  TfrmCadastroConta.Cadastrar(self);
end;

procedure TfrmLogin.soNumeros(Sender: TObject; var key: Char);
begin
  TValida.SoNumero(Sender, key);
end;

end.
