import std;

void main() {
    long N, M;
    readfln("%d %d", N, M);

    long[] R = new long[](N);
    foreach (ref r; R) {
        long C, S;
        readfln("%d %d", C, S);

        long T = min(M, C - S);
        M -= T;
        r = S + T;
    }

    string res = format("%(%d\n%)", R);
    res.writeln;
}
