unit CadastroConta;

interface

uses ValidaTexto, Global, ContaBancaria,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Mask;

type
  TfrmCadastroConta = class(TForm)
    pnlOpcoes: TPanel;
    pnlCadastroConta: TPanel;
    lblConta: TLabel;
    lblNomeTitular: TLabel;
    edtNome: TEdit;
    lblCpf: TLabel;
    edtSenha: TEdit;
    lblSenha: TLabel;
    edtNumeroConta: TEdit;
    lblNumeroConta: TLabel;
    medtCpf: TMaskEdit;
    shpGravar: TShape;
    shpCancelar: TShape;
    sbtnGravar: TSpeedButton;
    sbtnCancelar: TSpeedButton;
    procedure Salvar(Sender: TObject);
    procedure bloqueiaEspaco(Sender: TObject; var key: Char);
    procedure soNumeros(Sender: TObject; var key: Char);
    procedure removeEspaco(Sender: TObject);
    procedure sbtnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    class procedure Cadastrar (pOwner: TComponent);
    class procedure Editar (pOwner: TComponent);
  end;

var
  frmCadastroConta: TfrmCadastroConta;

implementation

{$R *.dfm}

{ TfrmCadastroConta }

class procedure TfrmCadastroConta.Editar(pOwner: TComponent);
begin
  var lfrmCadastroConta := TfrmCadastroConta.Create(pOwner);

  lfrmCadastroConta.edtNome.Text := Conta.getNomeTitular;
  lfrmCadastroConta.medtCpf.Text := Conta.getCpf;
  lfrmCadastroConta.edtSenha.Text := Conta.getSenha;
  lfrmCadastroConta.edtNumeroConta.Text:= Conta.getNumeroConta;

  try
    if (lfrmCadastroConta.showModal = mrOK) then
      Conta.SetNome(lfrmCadastroConta.edtNome.Text);
      Conta.setCpf(lfrmCadastroConta.medtCpf.Text);
      Conta.setSenha(lfrmCadastroConta.edtSenha.Text);
      Conta.setNumeroConta(lfrmCadastroConta.edtNumeroConta.Text);
  finally

  end;
end;

procedure TfrmCadastroConta.removeEspaco(Sender: TObject);
begin
  TValida.RemoveEspaco(Sender);
end;

procedure TfrmCadastroConta.Salvar(Sender: TObject);
begin

  if edtNome.Text = '' then
    ShowMessage('Informe o nome do titular da conta')
  else if medtCpf.text = '   .   .   -  ' then
    ShowMessage('Informe o CPF do titular da conta')
  else if edtSenha.text = '' then
    ShowMessage('Informe a senha para acessar sua conta')
  else if edtNumeroConta.Text = '' then
    ShowMessage('Informe o número da sua conta')
  else
    ModalResult := mrOk
end;

procedure TfrmCadastroConta.sbtnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmCadastroConta.soNumeros(Sender: TObject; var key: Char);
begin
  TValida.SoNumero(Sender, key);
end;

procedure TfrmCadastroConta.bloqueiaEspaco(Sender: TObject; var key: Char);
begin
  TValida.bloqueiaEspaco(Sender, key);
end;

class procedure TfrmCadastroConta.Cadastrar(pOwner: TComponent);
begin
  var
    lfrmCadastroConta := TfrmCadastroConta.Create(pOwner);

  try
    if lfrmCadastroConta.showModal = mrOK then
      begin
        Conta := TContaBancaria.CriarConta(lfrmCadastroConta.edtNumeroConta.Text , lfrmCadastroConta.edtNome.Text, lfrmCadastroConta.medtCpf.Text, lfrmCadastroConta.edtSenha.Text);
        ShowMessage('Conta criada com sucesso!')
      end;
  finally
    lfrmCadastroConta.Free;
  end;
end;

end.
