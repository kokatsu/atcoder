import std;

void main() {
    string S, T, U;
    readfln("%s", S);
    readfln("%s", T);
    readfln("%s", U);

    string res = (S.canFind(U[0]) && T.canFind(U[1])) ? "Yes" : "No";
    res.writeln;
}
