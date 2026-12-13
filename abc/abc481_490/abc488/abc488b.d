import std;

void main() {
    dchar[] S;
    readfln("%s", S);

    dchar[] res = S.sort.uniq.array;
    res.writeln;
}
