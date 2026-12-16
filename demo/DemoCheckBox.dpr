program DemoCheckBox;

uses
  System.Classes,
  System.SysUtils,
  Winapi.Windows,
  Vcl.Forms,
  Vcl.Controls,
  Vcl.Graphics,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Imaging.pngimage,
  FluiCheckBox4D in '..\Source\FluiCheckBox4D.pas';

const
  GOOGLE_SANS_FILE = 'GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

function FindAsset(const ASubDir, AFile: string): string;
var
  LBase: string;
  I: Integer;
begin
  LBase := ExtractFilePath(ParamStr(0));
  for I := 0 to 3 do
  begin
    Result := ExpandFileName(LBase + ASubDir + '\' + AFile);
    if FileExists(Result) then Exit;
    LBase := LBase + '..\';
  end;
  Result := '';
end;

procedure RegisterGoogleSans;
var
  LPath: string;
begin
  LPath := FindAsset('fonts-style', GOOGLE_SANS_FILE);
  if LPath <> '' then
    AddFontResourceEx(PChar(LPath), FR_PRIVATE, nil);
end;

procedure BuildHeader(AForm: TForm; const AName: string);
var
  LImg: TImage;
  LLabel: TLabel;
  LPath: string;
begin
  LImg := TImage.Create(AForm);
  LImg.Parent := AForm;
  LImg.SetBounds(20, 8, 179, 74);
  LImg.Center := True;
  LImg.Proportional := True;
  LPath := FindAsset('assets', 'FLUI-logo.png');
  if LPath <> '' then
    LImg.Picture.LoadFromFile(LPath);

  LLabel := TLabel.Create(AForm);
  LLabel.Parent := AForm;
  LLabel.SetBounds(208, 14, 400, 34);
  LLabel.Caption := AName;
  LLabel.Font.Size := 18;
  LLabel.Font.Style := [fsBold];
  LLabel.Font.Color := $00333333;

  LLabel := TLabel.Create(AForm);
  LLabel.Parent := AForm;
  LLabel.SetBounds(208, 54, 500, 20);
  LLabel.Caption := 'Demonstração interativa do componente';
  LLabel.Font.Size := 10;
  LLabel.Font.Color := $00808080;
end;

function MakeTitle(AForm: TForm; const AText: string; X, Y: Integer): TLabel;
begin
  Result := TLabel.Create(AForm);
  Result.Parent := AForm;
  Result.SetBounds(X, Y, 300, 22);
  Result.Caption := AText;
  Result.Font.Size := 11;
  Result.Font.Style := [fsBold];
  Result.Font.Color := $00333333;
end;

type
  TFormDemo = class(TForm)
  private
    FStatus: TLabel;
    procedure Changed(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
  end;

constructor TFormDemo.Create(AOwner: TComponent);
const
  TOP = 110;

  function Add(const ACaption: string; X, Y: Integer; AChecked: Boolean;
    APos: TFluiLabelPosition = lpRight): TFluiCheckBox4D;
  begin
    Result := TFluiCheckBox4D.Create(Self);
    Result.Parent := Self;
    Result.SetBounds(X, Y, 220, 34);
    Result.Caption := ACaption;
    Result.Checked := AChecked;
    Result.LabelPosition := APos;
    Result.Font.Size := 10;
    Result.OnCheckedChanged := Changed;
  end;

var
  C: TFluiCheckBox4D;
begin
  inherited CreateNew(AOwner);
  Caption := 'FluiCheckBox4D - Demo Interativa';
  ClientWidth := 760;
  ClientHeight := 470;
  Color := clWhite;
  Position := poScreenCenter;
  Font.Name := 'Google Sans';
  Font.Size := 10;

  BuildHeader(Self, 'FluiCheckBox4D');

  MakeTitle(Self, 'Estados', 30, TOP);
  Add('Desmarcado', 30, TOP + 34, False);
  Add('Marcado', 30, TOP + 74, True);
  Add('Aceito os termos de uso', 30, TOP + 114, True);

  MakeTitle(Self, 'Posição do rótulo', 290, TOP);
  Add('À direita (lpRight)', 290, TOP + 34, True, lpRight);
  Add('À esquerda (lpLeft)', 290, TOP + 74, True, lpLeft);
  Add('Acima (lpTop)', 290, TOP + 114, False, lpTop).Height := 56;
  Add('Abaixo (lpBottom)', 290, TOP + 184, True, lpBottom).Height := 56;

  MakeTitle(Self, 'Cores e formato', 530, TOP);
  C := Add('Verde, arredondado', 530, TOP + 34, True);
  C.Rounding := 9;
  C.BoxSize := 22;
  C.CheckedColor := $0050B83C;
  C.ColorCheckedStart := $0070CC5A;
  C.ColorCheckedEnd := $0050B83C;
  C := Add('Roxo, quadrado', 530, TOP + 74, True);
  C.Rounding := 0;
  C.CheckedColor := $00C0409A;
  C.ColorCheckedStart := $00D060B0;
  C.ColorCheckedEnd := $00C0409A;
  C := Add('Sem gradiente', 530, TOP + 114, False);
  C.UseGradient := False;
  C.BorderColor := $00FF8000;

  FStatus := TLabel.Create(Self);
  FStatus.Parent := Self;
  FStatus.SetBounds(30, 430, 700, 20);
  FStatus.Font.Size := 10;
  FStatus.Font.Color := $00808080;
  FStatus.Caption := 'Evento OnCheckedChanged: clique em um checkbox';
end;

procedure TFormDemo.Changed(Sender: TObject);
const
  ESTADO: array[Boolean] of string = ('desmarcado', 'marcado');
begin
  with TFluiCheckBox4D(Sender) do
    FStatus.Caption := Format('Evento OnCheckedChanged: "%s" ficou %s',
      [Caption, ESTADO[Checked]]);
end;

var
  F: TFormDemo;
begin
  RegisterGoogleSans;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiCheckBox4D - Demo Interativa';
  Application.CreateForm(TFormDemo, F);
  Application.Run;
end.
