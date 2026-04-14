unit uFuncoesIBGE;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Net.HttpClient,
  System.Net.URLClient,
  System.Net.HttpClientComponent,
  uMunicipio,
  System.JSON,
  uConstantes;



Type
  TLerIBGE = class
  private
    public
      class function BuscarMunicipio(const NomeMunicipio: string): TMunicipio;
  end;

implementation

{ TLerIBGE }


class function TLerIBGE.BuscarMunicipio(const NomeMunicipio: string): TMunicipio;
var
  Client: TNetHTTPClient;
  Response: IHTTPResponse;
  JSONArray: TJSONArray;
  Obj, Microrregiao, Mesorregiao, UF, Regiao: TJSONObject;
  I: Integer;
  NomeAPI: string;
begin
  Client := TNetHTTPClient.Create(nil);
  try
    Response := Client.Get(URL_IBGE);
    JSONArray := TJSONObject.ParseJSONValue(Response.ContentAsString) as TJSONArray;
    try
      for I := 0 to JSONArray.Count - 1 do
      begin
        Obj := JSONArray.Items[I] as TJSONObject;
        NomeAPI := Obj.GetValue<string>('nome');
        if SameText(NomeAPI, NomeMunicipio) then
        begin
          Result.Nome := NomeAPI;
          Result.Codigo := Obj.GetValue<string>('id');

          Microrregiao := Obj.GetValue<TJSONObject>('microrregiao');
          Mesorregiao := Microrregiao.GetValue<TJSONObject>('mesorregiao');
          UF := Mesorregiao.GetValue<TJSONObject>('UF');
          Regiao := UF.GetValue<TJSONObject>('regiao');

          Result.UF := UF.GetValue<string>('sigla');
          Result.Regiao := Regiao.GetValue<string>('nome');

          Break;
        end;
      end;
    finally
      JSONArray.Free;
    end;

  finally
    Client.Free;
  end;
end;

end.
