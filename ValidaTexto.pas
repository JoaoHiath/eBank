unit ValidaTexto;

interface

type

TValida = class
  private

  public
    class procedure bloqueiaEspaco(Sender: TObject; var key: char);
    class procedure SoNumero (Sender: TObject; var key: char);
    class procedure RemoveEspaco(Sender: TObject);
end;

implementation
{ TValida }

uses Vcl.StdCtrls, System.SysUtils;

class procedure TValida.bloqueiaEspaco(Sender: TObject; var key: char);
var Edit: TEdit;
begin
  Edit := TEdit(Sender);

  if (Key = ' ') and (Edit.SelStart = 0) then
      Key := #0

  else if (Key = ' ') and (Edit.SelStart > 0) and (Edit.Text[Edit.SelStart] = ' ') or ((Key = ' ') and (Edit.SelStart < Length(Edit.Text)) and (Edit.Text[Edit.SelStart + 1] = ' ')) then
      Key := #0;
end;

class procedure TValida.RemoveEspaco(Sender: TObject);
begin
  TEdit(Sender).Text := Trim(TEdit(Sender).Text)
end;

class procedure TValida.SoNumero(Sender: TObject; var key: char);
begin
  if not CharInSet(Key, ['0'..'9', #8]) then
    Key := #0;
end;

end.
