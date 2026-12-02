{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
program AoC;

uses
    SysUtils,
    FileUtils,
    Generics.Collections;

type
    TData = Array of Integer;
    TIntPair = specialize TPair<Integer, Integer>;
    TCounter = specialize TDictionary<Integer, Integer>;

const
    { Each input line is 3 digits + a new line character }
    CHARS = 4;

function ReadInput: TData;
var
    Content, Element: String;
    L, I, K, Number: Integer;
begin
    Content := ReadEntireFile('input.txt');
    L := Length(Content);

    Result := nil;
    SetLength(Result, (L - L mod CHARS) div CHARS);

    I := 0; K := 0;
    while K + (CHARS-1) <= Length(Content) do
    begin
        Element := Copy(Content, K + 1, CHARS - 1);

        if not TryStrToInt(Element, Number) then
        begin
            Writeln('Invalid input'); Halt(1);
        end;

        Result[I] := Number;
        Inc(I); Inc(K, CHARS);
    end;
end;

var
    Data: TData;
    Counter: TCounter;
    I, Value: Integer;
    M1, M2, M3: TIntPair;
    Rec: TIntPair;
begin
    Data := ReadInput;
    Counter := TCounter.Create;

    M1.Value := 999; M2.Value := 999; M3.Value := 999;
    for I := Low(Data) to High(Data) do
    begin
        if not Counter.TryGetValue(Data[I], Value) then
            Value := 0;

        Counter.AddOrSetValue(Data[I], Value + 1);
    end;

    for Rec in Counter do
    begin
        if Rec.Value < M1.Value then
        begin
            M3 := M2;
            M2 := M1;
            M1 := Rec;
        end
        else if Rec.Value < M2.Value then
        begin
            M3 := M2;
            M2 := Rec;
        end
        else if Rec.Value < M3.Value then
        begin
            M3 := Rec;
        end;
    end;

    WriteLn(
        M1.Key, ' * ', M2.Key, ' * ', M3.Key,
        ' = ', M1.Key * M2.Key * M3.Key
    );
end.

