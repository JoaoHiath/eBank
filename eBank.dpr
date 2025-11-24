program eBank;

uses
  Vcl.Forms,
  Main in 'Main.pas' {frmMain},
  Access in 'Access.pas' {frmLogin},
  CadastroConta in 'CadastroConta.pas' {frmCadastroConta},
  TelaValor in 'TelaValor.pas' {frmValor},
  ContaBancaria in 'ContaBancaria.pas',
  Global in 'Global.pas',
  ValidaTexto in 'ValidaTexto.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.Run;
end.
