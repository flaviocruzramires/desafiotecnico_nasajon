unit uFuncoesSupabase;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Net.HttpClient,
  System.Net.URLClient,
  System.Net.HttpClientComponent,
  uConstantes;

Type
  TSupabase = class
    public
      class function loginSupabaseData(const AEmail : String ; APassword : string) : string;
  end;


implementation

{ TSupabase }


class function TSupabase.loginSupabaseData(const AEmail: String;
  APassword: string): string;
var
  Client: TNetHTTPClient;
  Response: IHTTPResponse;
  Body : TStringStream;
begin
  Client := TNetHTTPClient.Create(nil);
  Body := TStringStream.Create('{"email":"'+AEmail+'","password":"'+APassword+'"}', TEncoding.UTF8);
  try
    Client.CustomHeaders['apikey'] := PUBLIC_API_KEY;
    Client.CustomHeaders['Content-Type'] := 'application/json';
    Response := Client.Post(
      URL_LOGIN,
      Body
    );
    Result := Response.ContentAsString;
  finally
    Body.Free;
    Client.Free;
  end;

end;


//class function TSupabase.PostSupabaseData: string;
//var
//  Client: TNetHTTPClient;
//  Response: IHTTPResponse;
//  Body: TStringStream;
//begin
//  Client := TNetHTTPClient.Create(nil);
//  Body := TStringStream.Create('{"nome":"Flavio","idade":30}', TEncoding.UTF8);
//  try
//    Client.CustomHeaders['apikey'] := 'SUA_API_KEY_AQUI';
//    Client.CustomHeaders['Authorization'] := 'Bearer SUA_API_KEY_AQUI';
//    Client.CustomHeaders['Content-Type'] := 'application/json';
//    Client.CustomHeaders['Prefer'] := 'return=representation';
//
//    Response := Client.Post(
//      'https://mynxlubykylncinttggu.supabase.co/rest/v1/sua_tabela',
//      Body
//    );
//
//    Result := Response.ContentAsString;
//  finally
//    Body.Free;
//    Client.Free;
//  end;
//end;

end.
