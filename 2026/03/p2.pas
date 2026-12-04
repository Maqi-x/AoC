{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
program AoC;

uses
    SysUtils,
    FileUtils;

const
    MW = 140;
    MH = 140;

    MAX_SIDE_LENGTH = 140;

type
    TMap = Array[0..MW, 0..MH] of Boolean;

var
    Map: TMap;
    Count: Integer;

function ReadInput: TMap;
var
    Content: String;
    X, Y: Integer;
    C: Char;
begin
    Content := ReadEntireFile('input.txt');

    for Y := 0 to MH do
    begin
        for X := 0 to MW do
        begin
            C := Content[Y * (MW + 2) + X + 1];
            case C of
                '#': Result[X, Y] := True;
                else Result[X, Y] := False;
            end;
        end;
    end;
end;

procedure BruteforceSquares(X, Y: Integer);
var
    Shift: Integer;
    Offset: Integer;
    Square: Boolean;
begin
    for Shift := 1 to MAX_SIDE_LENGTH do
    begin
        if (X + Shift > MW) or (Y + Shift > MH) then
            Break;

        for Offset := 0 to MAX_SIDE_LENGTH do
        begin
            if (X - Offset < 0) or
               (Y + Offset > MH) or
               (X + Shift - Offset < 0) or
               (Y + Shift + Offset > MH) then
                Continue;

            Square := True; { checked by the caller }
            Square := Square and Map[X + Shift, Y + Offset];
            Square := Square and Map[X - Offset, Y + Shift];
            Square := Square and Map[X + Shift - Offset, Y + Shift + Offset];

            if Square then Inc(Count);
        end;
    end;
end;

var
    X, Y: Integer;
begin
    Map := ReadInput;
    for Y := 0 to MH do
        for X := 0 to MW do
            if Map[X, Y] then
                BruteforceSquares(X, Y);

    WriteLn(Count);
end.

