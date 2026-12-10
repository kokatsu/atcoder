import std;

void main() {
    long N, M, S;
    readfln("%d %d %d", N, M, S);

    long[] P = readln.chomp.split.to!(long[]);

    long res = S;
    foreach (_; 0 .. M) {
        long T, Q;
        readfln("%d %d", T, Q);

        long X = P[T - 1] * Q;

        res += (X + 1) / 2;
    }

    res.writeln;
}
