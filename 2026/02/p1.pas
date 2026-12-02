{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
program AoC;

uses
    SysUtils,
    FileUtils,
    Generics.Collections;

type
    TColor = Integer;
    TProg = Array of TColor;

const
    R = 0; O = 1;
    Y = 2; G = 3;
    B = 4; V = 5;
    COUNT = 6;

function ReadInput: TProg;
var
    Content: String;
    I, C: Integer;
begin
    Content := ReadEntireFile('input.txt');

    Result := nil;
    SetLength(Result, Length(Content));

    C := 0;
    for I := Low(Content) to High(Content) do
    begin
        case Content[I] of
            'r': Result[C] := R;
            'o': Result[C] := O;
            'y': Result[C] := Y;
            'g': Result[C] := G;
            'b': Result[C] := B;
            'v': Result[C] := V;
            else Dec(C);
        end;

        Inc(C);
    end;

    SetLength(Result, C);
end;

var
    Prog: TProg;
    Curr, Next: TColor;
    Total, By, I: Integer;
begin
    Prog := ReadInput;
    Total := 0;
    Curr := R;

    for I := Low(Prog) to High(Prog) do
    begin
        Next := Prog[I];
        By := (Next - Curr) mod COUNT;
        if By < 0 then By := By + COUNT;

        { I actually spent so much time on it...
          The robot always goes to the NEXT occurrence }
        if By = 0 then By := COUNT;

        {WriteLn('From ', Curr, ' to ', Next, ': ', By);}

        Curr := (Curr + By) mod COUNT;
        Inc(Total, By);
    end;

    WriteLn(Total);
end.
