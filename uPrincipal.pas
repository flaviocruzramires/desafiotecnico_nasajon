unit uPrincipal;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.JSON,
  System.Classes,
  System.Variants,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.Mask, Vcl.Grids;

type
  TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    edtEmail: TEdit;
    Label1: TLabel;
    medtSenha: TMaskEdit;
    Label2: TLabel;
    BtEfetuarLogin: TButton;
    LblObtidoToken: TLabel;
    GroupBox2: TGroupBox;
    BtPesquisarIBGE: TButton;
    MunicipioInput: TStringGrid;
    GroupBox3: TGroupBox;
    Button1: TButton;
    procedure BtEfetuarLoginClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtPesquisarIBGEClick(Sender: TObject);
    procedure MunicipioInputSelectCell(Sender: TObject; ACol, ARow: LongInt;
      var CanSelect: Boolean);
  private
    FACCESS_TOKEN : String;
    FMunicipiosInput : TStringList;
    FPesquisarPor : String;
    FResultado : TStringList;
    function GetAccessToken(const AJson: string): string;
    function CarregarCSVDoArquivo(const ACaminho: string): TStringList;
    procedure LoadCSV(const ACaminho: string; AGrid: TStringGrid);
    procedure DefinirMunicipioInicial;
    procedure AtualizarBotaoPesquisarPor;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses uFuncoesSupabase, uConstantes, uFuncoesGenericas, uFuncoesIBGE, uMunicipio;


procedure TForm1.BtEfetuarLoginClick(Sender: TObject);
begin
  FACCESS_TOKEN := GetAccessToken( TSupabase.loginSupabaseData(edtEmail.Text,medtSenha.Text));
  LblObtidoToken.Visible:= not FACCESS_TOKEN.IsEmpty;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  edtEmail.Text := EMAIL_CANDIDATO;
  medtSenha.Text := PASSWORD_CANDIDATO;
  LblObtidoToken.Caption := TOKEN_OBTIDO_COM_SUCESSO;
  FMunicipiosInput :=CarregarCSVDoArquivo('input.csv') ;
  LoadCSV('input.csv',MunicipioInput);
  DefinirMunicipioInicial;
  AtualizarBotaoPesquisarPor;
  if not Assigned(FResultado) then
    FResultado := TStringList.Create;

end;

procedure TForm1.DefinirMunicipioInicial;
begin
  FPesquisarPor := MunicipioInput.Cells[0, 1];
end;


function TForm1.GetAccessToken(const AJson: string): string;
var
  JSONObject: TJSONObject;
begin
  Result := '';
  JSONObject := TJSONObject.ParseJSONValue(AJson) as TJSONObject;
  try
    if Assigned(JSONObject) then
      Result := JSONObject.GetValue<string>('access_token');
  finally
    JSONObject.Free;
  end;
end;

procedure TForm1.BtPesquisarIBGEClick(Sender: TObject);
var
  Municipio: TMunicipio;
begin
  Municipio := TLerIBGE.BuscarMunicipio(FPesquisarPor);

  ShowMessage(
    'Nome: ' + Municipio.Nome + sLineBreak +
    'UF: ' + Municipio.UF + sLineBreak +
    'Código: ' + Municipio.Codigo + sLineBreak +
    'Região: ' + Municipio.Regiao
  );
end;

function TForm1.CarregarCSVDoArquivo(const ACaminho: string): TStringList;
begin
  Result := TStringList.Create;

  if not FileExists(ACaminho) then
    raise Exception.Create('Arquivo não encontrado: ' + ACaminho);

  Result.LoadFromFile(ACaminho, TEncoding.UTF8);
end;


procedure TForm1.LoadCSV(const ACaminho: string; AGrid: TStringGrid);
var
  Lista: TStringList;
  Linha: TStringList;
  I: Integer;
begin
  if not FileExists(ACaminho) then
    raise Exception.Create('Arquivo não encontrado: ' + ACaminho);

  Lista := TStringList.Create;
  Linha := TStringList.Create;
  try
    Linha.Delimiter := ',';
    Linha.StrictDelimiter := True;
    Lista.LoadFromFile(ACaminho, TEncoding.UTF8);

    if Lista.Count = 0 then
      Exit;

    Linha.DelimitedText := Lista[0];
    AGrid.ColCount := Linha.Count;
    AGrid.RowCount := Lista.Count;

    for I := 0 to Linha.Count - 1 do
      AGrid.Cells[I, 0] := Linha[I];

    for I := 1 to Lista.Count - 1 do
    begin
      Linha.DelimitedText := Lista[I];

      if Linha.Count >= 2 then
      begin
        AGrid.Cells[0, I] := Linha[0];
        AGrid.Cells[1, I] := Linha[1];
      end;
    end;

  finally
    Lista.Free;
    Linha.Free;
  end;
end;


procedure TForm1.MunicipioInputSelectCell(Sender: TObject; ACol, ARow: LongInt;
  var CanSelect: Boolean);
begin
  if ARow > 0 then
  begin
    FPesquisarPor := MunicipioInput.Cells[0, ARow];
    AtualizarBotaoPesquisarPor;
  end;
end;

procedure TForm1.AtualizarBotaoPesquisarPor;
begin
  BtPesquisarIBGE.Caption := 'Pesquisar por '+ FPesquisarPor;
end;

end.
