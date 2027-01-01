import std;

void main() {
    int N, K;
    readfln("%d %d", N, K);

    int res, P;
    foreach (i; 0 .. N) {
        int T;
        readfln("%d", T);

        if (i > 0 && abs(P - T) >= K) {
            ++res;
        }

        P = T;
    }

    res.writeln;
}
