unit ContaBancaria;

interface

uses
  System.Classes,Vcl.Forms,System.SysUtils, Vcl.Dialogs;

type

  TContaBancaria = class

private

FnumeroConta: integer;
FnomeTitular: string;
Fcpf: string;
Fsaldo: double;
Fsenha: string;

public

constructor CriarConta(Numeroconta: string; Nome: string; cpf: string; Senha: string);
procedure Depositar (Valor: double);
procedure Sacar(Valor: double);
procedure ExibirSaldo;
function getCpf():string;
function getSenha: string;
function getNumeroConta: string;
function getNomeTitular: string;
function getSaldo:string;
procedure setNome(Nome: string);
procedure setCpf(cpf: string);
procedure setSenha(senha: string);
procedure setNumeroConta(numeroConta: string);

end;

implementation

{ TContaBancaria }

{ TContaBancaria }

constructor TContaBancaria.CriarConta(Numeroconta: string; Nome: string; cpf: string; Senha: string);
begin
  FNumeroconta := StrToInt(NumeroConta);
  FnomeTitular := Nome;
  Fcpf := cpf;
  FSenha := senha;

  Fsaldo:= 0;
end;

procedure TContaBancaria.Depositar(Valor: double);
begin
  Fsaldo := Fsaldo + Valor;
end;

procedure TContaBancaria.ExibirSaldo;
begin
  ShowMessage('O saldo atual é de R$' + FloatToStr(Fsaldo));
end;

procedure TContaBancaria.Sacar(Valor: double);
begin
  if  Fsaldo >= Valor then
    begin
      Fsaldo :=  Fsaldo - Valor
    end
  else
    ShowMessage('Saldo insuficiênte, verifique se tem o valor disponível para sacar');
end;


procedure TContaBancaria.setCpf(cpf: string);
begin
  Fcpf := cpf;
end;

procedure TContaBancaria.setNome(Nome: string);
begin
  FnomeTitular := Nome;
end;

procedure TContaBancaria.setNumeroConta(numeroConta: string);
begin
   FnumeroConta := StrToInt(numeroConta);
end;

procedure TContaBancaria.setSenha(senha: string);
begin
  Fsenha := senha;
end;

function TContaBancaria.getCpf: string;
begin
  result := Fcpf;
end;

function TContaBancaria.getNomeTitular: string;
begin
  Result := FnomeTitular;
end;

function TContaBancaria.getNumeroConta: string;
begin
  Result := inttostr(FnumeroConta);
end;

function TContaBancaria.getSenha: string;
begin
  Result := Fsenha;
end;

function TContaBancaria.getSaldo: string;
begin
 Result := 'R$' + FloatToStr(Fsaldo);
end;

end.
