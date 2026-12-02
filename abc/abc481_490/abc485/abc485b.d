import std;

void main() {
    int N, M;
    readfln("%d %d", N, M);

    string[] S = new string[](N);
    foreach (ref s; S) {
        readfln("%s", s);
    }

    bool isDrain = S[0].count('x') == 1;
    size_t p = isDrain ? S[0].countUntil('x') + 1 : S.countUntil!(s => s[0] == 'x') + 1;

    string res = format("%s %d", isDrain ? "Drain" : "Faucet", p);
    res.writeln;
}
