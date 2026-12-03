{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
program AoC;

uses
    Math,
    SysUtils,
    FileUtils,
    Generics.Collections;

type
    TColor = Integer;
    TProg = specialize TDictionary<
        TColor, { color }
        Integer { how much left }
    >;

const
    R = 0; O = 1;
    Y = 2; G = 3;
    B = 4; V = 5;
    COUNT = 6;

function ReadInput: TProg;
var
    Content: String;
    Color: TColor;
    I, Value: Integer;
begin
    Content := ReadEntireFile('input.txt');

    Result := TProg.Create;
    for Color in [R, O, Y, G, B, V] do
        Result.Add(Color, 0);

    for I := Low(Content) to High(Content) do
    begin
        case Content[I] of
            'r': Color := R;
            'o': Color := O;
            'y': Color := Y;
            'g': Color := G;
            'b': Color := B;
            'v': Color := V;
            else Continue;
        end;

        Result[Color] := Result[Color] + 1;
    end;
end;

var
    Prog: TProg;
    Curr, Next: TColor;
    Exhausted: Boolean;
    I, Total: Integer;
begin
    Prog := ReadInput;
    Curr := R;

    Exhausted := False;
    while not Exhausted do
    begin
        { N, N-1, ..., 2, 1 }
        for I := COUNT downto 1 do
        begin
            Next := (Curr + I) mod COUNT;
            if Prog[Next] <> 0 then
            begin
                Curr := Next;
                Inc(Total, I);
                Prog[Curr] := Prog[Curr] - 1;
                Break;
            end
            else if I = 1 then
                Exhausted := True;
        end;
    end;
    WriteLn(Total);
end.

