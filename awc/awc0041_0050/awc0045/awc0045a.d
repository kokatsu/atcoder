import std;

void main() {
    int N;
    readfln("%d", N);

    long res;
    foreach (_; 0 .. N) {
        string T;
        long P;
        readfln("%s %d", T, P);

        res += T == "normal" ? P : P / 2;
    }

    res.writeln;
}
