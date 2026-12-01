{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
unit FileUtils;

interface

function ReadEntireFile(Path: String): String;
procedure WriteEntireFile(Path: String; Content: String);

implementation

function ReadEntireFile(Path: String): String;
var
    TheFile: Text;
    Line: String;
begin
    Assign(TheFile, Path);
    Reset(TheFile);

    Result := '';
    while not Eof(TheFile) do
    begin
        Readln(TheFile, Line);
        Result := Result + Line + LineEnding;
    end;

    Close(TheFile);
end;

procedure WriteEntireFile(Path: String; Content: String);
var
    TheFile: Text;
begin
    Assign(TheFile, Path);
    Rewrite(TheFile);
    Write(TheFile, Content);
    Close(TheFile);
end;

end.
