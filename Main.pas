unit Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls;

type TTessera = Class(TPanel)
  private
    { Private declarations }
    F_X, F_Y: byte;
    F_CanMove: Boolean;
    Procedure SetX(value: byte);
    Procedure SetY(value: byte);
    procedure SetCanMove(value: Boolean);
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); Override;
  published
    { Published declarations }
    property X: byte read F_X write SetX;
    property Y: byte read F_Y write SetY;
    property CanMove: Boolean read F_CanMove write SetCanMove;
End;

type
  TMainForm = class(TForm)
    MasterPan: TPanel;
    btnNewGame: TButton;
    btnExit: TButton;
    txtMoveCounter: TEdit;
    lblMoveCounter: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure TesseraClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure btnNewGameClick(Sender: TObject);
  private
    { Private declarations }
    F_MoveCounter: word;
    
    procedure InitGame;
    procedure EndGame;
    Procedure Mischia;
    Procedure VerifyMove(CX: byte = 0; CY: byte = 0);
    Function ControlWin: boolean;
    Procedure ExecuteMove(X, Y: byte);
    Procedure ShiftCard(X, Y: byte);
    procedure SetCounter(value: word);
  public
    { Public declarations }
    MatPan: array[1..4, 1..4] of TTessera;
    ArrPan: array[1..16] of TTessera;
    HiddenPan: TTessera;
  published
    { Published declarations }
    property MoveCounter: word read F_MoveCounter write SetCounter;
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

{ TTessera }

constructor TTessera.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);

  Self.ParentFont := True;
  Self.ParentColor := False;
  Self.ParentBackground := False;

  Self.BorderStyle := bsSingle;
  Self.Font.Size := 60;
  Self.Font.Color := clYellow;

  Self.Font.Name:='Algerian';

  Height := 140;
  Width := 140;
end;

Procedure TTessera.SetX(value: byte);
begin
  if ((value = X) Or
      (Value < 1) Or
      (value > 4)) then Exit;

  F_X := value;
  Left := 8 + 188*(value - 1);

end;

Procedure TTessera.SetY(value: byte);
begin
  if ((value = Y) Or
      (Value < 1) Or
      (value > 4)) then Exit;

  F_Y := value;
  Top := 8 + 188*(value - 1);

end;

procedure TTessera.SetCanMove(value: Boolean);
begin
  if (value = F_CanMove) then Exit;

  F_CanMove := value;

  if (value) then Cursor := crHandPoint
             else Cursor := crDefault;

end;

{ TMainForm }

procedure TMainForm.InitGame;
var X, Y, N: Integer;
begin
  N := 1;
  for Y := 1 to 4 do
  Begin
    for X := 1 to 4 do
    Begin
      MatPan[X, Y] := ArrPan[N];
      N := N + 1;
    end;
  end;

  VerifyMove;

  MoveCounter := 0;
end;

procedure TMainForm.EndGame;
begin
  MessageDlg('Congratulazioni!! Hai completato la partita in sole ' + 
    IntToStr(MoveCounter) + ' mosse.',
    mtInformation, [mbOK], 0);
end;

Procedure TMainForm.Mischia;
var I: word;
    N: byte;
    LastX, LastY: byte;
    Cond: boolean;
begin
  Randomize;
  LastX := 0;
  LastY := 0;

  For I := 1 to 10000 do
  begin
    Repeat
      N := Random(16) + 1;
      Cond := ((ArrPan[N].X <> LastX) or (ArrPan[N].Y <> LastY));
    Until (Cond and ArrPan[N].CanMove);

    LastX := HiddenPan.X;
    LastY := HiddenPan.Y;

    ExecuteMove(ArrPan[N].X, ArrPan[N].Y);
  end;
end;

Procedure TMainForm.ExecuteMove(X, Y: byte);
var St: shortint;
    I: byte;
    XVoid, YVoid: byte;
begin
  XVoid := HiddenPan.X;
  YVoid := HiddenPan.Y;

  if (X <> XVoid) then
  begin
    if (X > XVoid) then
        for I := XVoid + 1 to X do ShiftCard(I, Y)
      else
        for I := XVoid - 1 downto X do ShiftCard(I, Y);
  end;

  if (Y <> YVoid) then
  begin
    if (Y > YVoid) then
        for I := YVoid + 1 to Y do ShiftCard(X, I)
      else
        for I := YVoid - 1 downto Y do ShiftCard(X, I);
  end;

  MoveCounter := MoveCounter + 1;
  VerifyMove;
end;

Procedure TMainForm.ShiftCard(X, Y: byte);
var SwapCard: TTessera;
    XVoid, YVoid: byte;
begin
  XVoid := HiddenPan.X;
  YVoid := HiddenPan.Y;

  SwapCard := MatPan[XVoid, YVoid];
  MatPan[XVoid, YVoid] := MatPan[X, Y];
  MatPan[X, Y] := SwapCard;

  MatPan[XVoid, YVoid].X := XVoid;
  MatPan[XVoid, YVoid].Y := YVoid;

  MatPan[X, Y].X := X;
  MatPan[X, Y].Y := Y;

end;

procedure TMainForm.SetCounter(value: word);
begin
  F_MoveCounter := value;
  txtMoveCounter.Text := IntToStr(value);
end;

Procedure TMainForm.VerifyMove(CX: byte = 0; CY: byte = 0);
var N: byte;
    Cond: Boolean;

begin
  for N := 1 to 15 do
  begin
    Cond := true;

    if (CX > 0) then Cond := Cond and (ArrPan[N].X = CX);

    if (CY > 0) then Cond := Cond and (ArrPan[N].Y = CY);

    Cond := Cond and
            ((ArrPan[N].X = HiddenPan.X) or
             (ArrPan[N].Y = HiddenPan.Y));

    ArrPan[N].CanMove := Cond;

  end;
end;

Function TMainForm.ControlWin: boolean;
var N, C, CurX, CurY: byte;
begin
  C := 0;

  for N := 1 to 16 do
  begin
    CurX := ArrPan[N].X;
    CurY := ArrPan[N].Y;

    if N = 4*(CurY - 1) + CurX then C := C + 1;
      
  end;

  Result := (C = 16);
end;

procedure TMainForm.FormCreate(Sender: TObject);
var X, Y, N: Integer;
    Pan: TTessera;
begin
  MasterPan.Height := 5*8 + 4*180;
  MasterPan.Width := 5*8 + 4*180;
  MasterPan.Top := 8;
  MasterPan.Left := 8;

  Height := 114 + 5*8 + 4*180;
  Width := 32 + 5*8 + 4*180;

  N := 1;
  for Y := 1 to 4 do
  Begin
    for X := 1 to 4 do
    Begin

      Pan := TTessera.Create(MasterPan);
      Pan.Parent := MasterPan;
      Pan.OnClick := TesseraClick;

      MatPan[X, Y] := Pan;
      ArrPan[N] := Pan;

      Pan.Caption := IntToStr(N);
      Pan.X := X;
      Pan.Y := Y;

      if (((X + Y) mod 2) = 0)
        then Pan.Color := clBlue
        else Pan.Color := clRed;

      if (N < 16)
        then
          Pan.Visible := true
        else
          begin
            HiddenPan := Pan;
            Pan.Visible := False;
          end;

      N := N + 1;
    end;
  end;

  InitGame;
end;

procedure TMainForm.TesseraClick(Sender: TObject);
var T: TTessera;
begin
  T := Sender as TTessera;

  if Not T.CanMove then
  begin
    MessageDlg('Questa mossa non è possibile in questo momento',
    mtInformation, [mbOK], 0);

    Exit;
  end;

  ExecuteMove(T.X, T.Y);
  
  if ControlWin Then EndGame;
  
end;

procedure TMainForm.btnExitClick(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.btnNewGameClick(Sender: TObject);
begin
  Mischia;
  MoveCounter := 0;
end;


end.
