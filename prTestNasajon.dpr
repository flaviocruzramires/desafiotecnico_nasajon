program prTestNasajon;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {Form1},
  uFuncoesSupabase in 'uFuncoesSupabase.pas',
  uConstantes in 'uConstantes.pas',
  uFuncoesIBGE in 'uFuncoesIBGE.pas',
  uMunicipio in 'uMunicipio.pas',
  uStats in 'uStats.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
