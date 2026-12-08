import std;

void main() {
    long N, M, T;
    readfln("%d %d %d", N, M, T);

    long[] C = new long[](N + 1), S = new long[](N + 1);
    foreach (_; 0 .. M) {
        long c, s;
        readfln("%d %d", c, s);

        ++C[c], S[c] += s;
    }

    size_t res = zip(C, S).count!(z => z[0] > 0 && z[1] / z[0] < T);
    res.writeln;
}
