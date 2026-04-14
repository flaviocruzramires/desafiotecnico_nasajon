unit uStats;

interface

Type
  TResultado = class
    private
      FTotalOk: integer;
      FTotalMunicipios: integer;
      FPopTotalOk: integer;
      FTotalNaoEncontrado: integer;
      FTotalErroApi: integer;
    public
      property TotalMunicipios : integer read FTotalMunicipios write FTotalMunicipios;
      property TotalOk : integer read FTotalOk write FTotalOk;
      property TotalNaoEncontrado : integer read FTotalNaoEncontrado write FTotalNaoEncontrado;
      property TotalErroApi : integer read FTotalErroApi write FTotalErroApi;
      property PopTotalOk : integer read FPopTotalOk write FPopTotalOk;
  end;

implementation

end.
